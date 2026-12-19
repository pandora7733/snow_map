// The Milky Way panorama, ESO/S. Brunier (CC BY 4.0).
TEXTURE2D(_MilkyWay); SAMPLER(sampler_MilkyWay);

float3 Sky(float3 d, float offsetU)
{
    float2 rot = float2(0.64*d.x + 0.768375*d.y, -0.768375*d.x + 0.64*d.y);
    // Unity imports the JPEG bottom-up. Wrap longitude derivatives at the seam.
    float2 uv = float2(0.5 + atan2(rot.x, -d.z) / TWO_PI + offsetU, 0.5 + asin(clamp(rot.y,-1,1)) / PI);
    float2 dx = ddx(uv), dy = ddy(uv);
    dx.x -= round(dx.x);
    dy.x -= round(dy.x);
    float3 c = SAMPLE_TEXTURE2D_GRAD(_MilkyWay, sampler_MilkyWay, uv, dx, dy).rgb;
    return pow(max(0, c - 0.052), 4.1) * float3(0.93,1.03,1.55) + 0.000045;
}

// The flight scene already moves the observer through a fixed sky.
float3 Sky(float3 d)
{
    return Sky(d, 0);
}
