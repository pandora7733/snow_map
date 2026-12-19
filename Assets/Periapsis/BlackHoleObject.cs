using UnityEngine;
using UnityEngine.Rendering;
using UnityEngine.Rendering.Universal;

namespace Periapsis
{
    [ExecuteAlways, DisallowMultipleComponent]
    public sealed class BlackHoleObject : MonoBehaviour
    {
        [SerializeField] MeshRenderer lightField;

        [Header("Accretion disc")]
        [SerializeField] bool disc = true;
        [SerializeField, Range(-3, 3)] float exposure = .6f;
        [SerializeField, Range(0, 3)] float glow = 1;
        [SerializeField, Range(0, 5)] float discDetail = 3;
        [SerializeField, Range(-3, 3)] float rotationSpeed = 1;
        [SerializeField, Range(0, 60)] float timeOffset = 12;
        [SerializeField] bool doppler = true;

        [Header("Gravitational lens")]
        [SerializeField] bool lens = true;
        [Tooltip("Bend the camera's opaque scene and sky. Without an opaque texture the disc still bends.")]
        [SerializeField, Range(0, 1)] float backgroundDistortion = 1;

        // The orbit table and seeded noise are identical for every instance.
        static Texture2D paths, turns, noise;
        static int users;
        MaterialPropertyBlock properties;
        bool dirty, hasColor, hasDepth;

        void OnEnable()
        {
            if (!lightField) return;
            if (users++ == 0)
            {
                (paths, turns) = PhotonPaths.Integrate();
                noise = PhotonPaths.Noise();
            }
            properties = new MaterialPropertyBlock();
            properties.SetTexture("_Paths", paths);
            properties.SetTexture("_Turns", turns);
            properties.SetTexture("_Turbulence", noise);
            dirty = true;
            RenderPipelineManager.beginCameraRendering += PrepareCamera;
        }

        void OnDisable()
        {
            if (properties == null) return;
            RenderPipelineManager.beginCameraRendering -= PrepareCamera;
            if (lightField) lightField.SetPropertyBlock(null);
            properties = null;
            if (--users != 0) return;
            Release(paths);
            Release(turns);
            Release(noise);
            paths = turns = noise = null;
        }

        static void Release(Texture2D texture)
        {
            if (Application.isPlaying) Destroy(texture);
            else DestroyImmediate(texture);
        }

        void OnValidate() => dirty = true;

        void PrepareCamera(ScriptableRenderContext context, Camera camera)
        {
            if (!lightField || !UniversalRenderPipeline.asset) return;
            // Read per-camera overrides without creating extra data or changing the scene's settings.
            bool color = UniversalRenderPipeline.asset.supportsCameraOpaqueTexture;
            bool depth = UniversalRenderPipeline.asset.supportsCameraDepthTexture;
            if (camera.TryGetComponent(out UniversalAdditionalCameraData data))
            {
                color = data.renderType == CameraRenderType.Base && data.requiresColorTexture;
                depth = data.requiresDepthTexture;
            }
            if (!dirty && hasColor == color && hasDepth == depth) return;
            hasColor = color;
            hasDepth = depth;
            dirty = false;
            properties.SetVector("_Effects", new Vector4(lens ? 1 : 0, doppler ? 1 : 0, disc ? 1 : 0, discDetail));
            properties.SetVector("_Emission", new Vector4(Mathf.Pow(2, exposure), glow, rotationSpeed, timeOffset));
            properties.SetVector("_Background", new Vector4(color && lens ? backgroundDistortion : 0, depth ? 1 : 0, 0, 0));
            lightField.SetPropertyBlock(properties);
        }
    }
}
