// Schwarzschild radius and light crossing time are the units of length and time.
// The log impact-parameter mapping matches PhotonPaths.cs.
static const float CriticalB = 2.59807621135;
static const float InnerRadius = 3.0;
static const float OuterRadius = 29.0;

TEXTURE2D(_Paths);        SAMPLER(sampler_Paths);
TEXTURE2D(_Turns);        SAMPLER(sampler_Turns);
TEXTURE2D(_Turbulence);   SAMPLER(sampler_Turbulence);

float2 Orbit(float phi, float row)
{
    float2 k = saturate(float2(phi / 9.0, row)) * (_Paths_TexelSize.zw - 1);
    return SAMPLE_TEXTURE2D_LOD(_Paths, sampler_Paths, (k + 0.5) * _Paths_TexelSize.xy, 0).rg;
}

float Integrand(float s, float z, float u)
{
    return rsqrt(max(1 - s*s*z*z*(1 - s*u), 0.0001));
}

// Five-point Gauss quadrature from infinity to the observer.
float ObserverPhi(float b, float invR)
{
    float z = b * invR;
    return z * (0.11846344 * (Integrand(0.04691008,z,invR) + Integrand(0.95308992,z,invR))
              + 0.23931434 * (Integrand(0.23076534,z,invR) + Integrand(0.76923466,z,invR))
              + 0.28444444 * Integrand(0.5,z,invR));
}

float Tortoise(float r)
{
    return r + log(max(0.001, r - 1));
}

float4 NoiseAt(float2 coord, float footprint)
{
    // Keep the fine grain of the supplied WebGL frame while filtering distant filaments.
    float level = max(0, log2(max(0.01, footprint)) - _Effects.w);
    return SAMPLE_TEXTURE2D_LOD(_Turbulence, sampler_Turbulence, coord / 256, level) - 0.5;
}

// Crossfade two advected noise fields so orbital shear never stretches a band indefinitely.
float Filaments(float logR, float angle, float time, float omega, float width)
{
    float p = angle / TWO_PI;
    float radial = logR * 32;
    float fp = width * 32;
    float4 warp = NoiseAt(float2(radial * 0.22, p * 256 - time * 0.215), fp * 0.22);
    float r = radial + warp.x * 0.45 + warp.w * 0.13;
    float4 bands = NoiseAt(float2(r * 0.78, 3.7), fp * 0.78);
    float4 fine = NoiseAt(float2(r * 3.85 + warp.y * 0.43, 30.4), fp * 3.85);
    float flow = 0;
    [unroll] for (int j = 0; j < 2; j++)
    {
        float phase = frac(time / 36 + 0.5 * j) - 0.5;
        float axis = (p - phase * 36 * omega / TWO_PI) * 256;
        float slope = axis + logR * 41;
        float4 a = NoiseAt(float2(r * 0.34 + j * 47, slope), max(fp * 0.4, fp * abs(phase) * 3));
        float4 b = NoiseAt(float2(r * 1.4 + a.b * 1.8, slope * 2 + a.r * 2.1), fp * 2.3);
        float4 c = NoiseAt(float2(r * 5.25 + b.a * 1.65, slope * 8 + b.g * 3), fp * 7);
        float4 grain = NoiseAt(float2(r * 13 + c.b * 2, slope * 32 + c.a * 4), fp * 21);
        flow += (0.5 + 0.5 * cos(phase * TWO_PI)) * (a.g * 0.83 + b.r * 0.77 + c.b * 0.56 + grain.g * 0.45);
    }
    return clamp(exp(1.07 * bands.r + 0.49 * bands.g + 0.43 * fine.b + 0.63 * warp.z + flow - 0.12), 0.19, 3.35);
}

float4 DiscEmission(float r, float angle, float time, float angularMomentum, float observerR, float footprint)
{
    float u = 1 / r;
    float omega = sqrt(0.5 * u) * u;
    float g = sqrt((1 - 1.5 * u) / (1 - 1 / observerR)) / max(0.001, 1 + _Effects.y * omega * angularMomentum);
    float profile = pow(4.1 * u, 3.30) * max(0, 1 - sqrt(InnerRadius * u)) / 0.145;
    float density = Filaments(log(r), angle, time, omega, footprint);
    float heat = max(0, pow(max(profile * density, 0.000001), 0.25) * g / 0.90);
    float3 tint = float3(1, 0.15 + 0.435 * pow(heat, 1.74), 0.068 + 0.31 * pow(heat, 3.66));
    tint = min(tint, float3(1, 1.25, 1.85));
    float intensity = 2.70 * pow(max(0,profile), 1.15) * density * pow(max(0,g / 0.90), 8.6);
    float edge = smoothstep(InnerRadius, InnerRadius + 0.17, r) * (1 - smoothstep(12, OuterRadius, r));
    return float4(tint * intensity * edge, edge * (0.98 - 0.76 * smoothstep(7, 19, r)));
}

struct LightRay
{
    float3 light;
    float3 outgoing;
    float transmission;
    float nearest;
};

// O and T span the ray plane. Depth is measured along the incoming ray,
// relative to its closest approach to the origin in flat space.
LightRay TraceRay(float R, float3 O, float3 T, float sa, float time, float minDepth)
{
    bool curved = _Effects.x > 0.5;
    float b = max(0.001, R * sa / (curved ? sqrt(1 - 1/R) : 1));
    float q = log(b / CriticalB);
    float row = saturate(0.5 + 0.5 * sign(q) * sqrt(abs(q) / 4));
    float turnUV = (row * (_Paths_TexelSize.w - 1) + 0.5) * _Paths_TexelSize.y;
    float2 endPoint = SAMPLE_TEXTURE2D_LOD(_Turns, sampler_Turns, float2(0.5,turnUV), 0).rg;
    float start = curved ? ObserverPhi(b, 1/R) : asin(min(sa, 1));
    float t0 = curved ? b * Orbit(start,row).y - Tortoise(R) : -R * cos(start);
    bool escaped = curved ? b > CriticalB : b > 1;
    float turn = curved ? endPoint.x : HALF_PI;
    float phiEnd = escaped ? 2 * turn - start : 0;
    LightRay ray;
    ray.outgoing = cos(phiEnd)*O + sin(phiEnd)*T;
    float shadow = curved ? CriticalB : 1;
    ray.nearest = escaped ? 1e6 : -sqrt(max(0, shadow*shadow - b*b));
    float L = b * cross(O,T).y;

    float viewY = O.y;
    if (abs(viewY) < 0.00046) viewY = viewY < 0 ? -0.00046 : 0.00046;
    float first = atan2(abs(viewY), -sign(viewY)*T.y);
    float3 side = cos(first)*O + sin(first)*T;
    float sideDepth = dot(side, -sqrt(saturate(1 - sa*sa))*O + sa*T);
    float angle = atan2(side.x, side.z);
    float through = 1;
    float3 col = 0;
    float pixelB = max(fwidth(b), 0.00001);
    if (_Effects.z > 0.5)
    {
        // Evaluate derivatives before divergent disc-hit branches on each crossing.
        [unroll] for (int i = 0; i < 3; i++)
        {
            float phi = start + first + i*PI;
            float phase = min(phi, 2*turn - phi);
            float2 w = curved ? Orbit(phase,row) : float2(sin(phase),0);
            float r = b / max(0.000001, w.x);
            float footprint = min(0.28, fwidth(r) / max(r,0.001));
            float depth = (i == 1 ? -sideDepth : sideDepth) * r;
            [branch] if (phase > 0 && r > InnerRadius && r < OuterRadius && through >= 0.006
                         && (escaped || phi <= turn) && depth >= minDepth)
            {
                float t = b*w.y - Tortoise(r);
                if (phi > turn) t = 2*endPoint.y - t;
                if (!curved) t = -r*cos(phi);
                float4 gas = DiscEmission(r, angle + i*PI, time - (t-t0), L, R, footprint);
                ray.nearest = min(ray.nearest, depth);
                col += through * gas.rgb;
                through *= 1 - gas.a;
            }
        }
        if (curved)
        {
            float edge = (b - CriticalB) / max(0.002, 0.39 * pixelB);
            float approaching = saturate(0.5 - 0.5 * L / CriticalB);
            float3 color = lerp(float3(1,0.49,0.27), float3(0.94,1.13,1.6), approaching);
            col += through * color * exp(-edge*edge) * (0.45 + 1.70 * approaching * approaching);
        }
    }
    ray.light = col;
    ray.transmission = escaped ? through : 0;
    return ray;
}
