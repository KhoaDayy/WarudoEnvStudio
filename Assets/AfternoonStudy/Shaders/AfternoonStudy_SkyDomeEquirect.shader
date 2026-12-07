// Built-in RP unlit equirectangular dome. The panorama is imported as a native linear HDR texture.
Shader "AfternoonStudy/SkyDomeEquirect"
{
    Properties
    {
        _MainTex ("Exterior panorama (linear HDR)", 2D) = "gray" {}
        _Exposure ("Exposure multiplier", Range(0, 8)) = 1
        _Rotation ("Yaw", Range(0, 360)) = 0
    }

    SubShader
    {
        Tags { "Queue"="Background+10" "RenderType"="Background" "IgnoreProjector"="True" }
        Cull Front
        ZWrite Off

        Pass
        {
            CGPROGRAM
            #pragma target 3.0
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"

            sampler2D _MainTex;
            float _Exposure;
            float _Rotation;

            struct Interpolators
            {
                float4 position : SV_POSITION;
                float3 direction : TEXCOORD0;
            };

            Interpolators vert(appdata_base input)
            {
                Interpolators output;
                output.position = UnityObjectToClipPos(input.vertex);
                float3 direction = mul((float3x3)unity_ObjectToWorld, input.vertex.xyz);
                float sine, cosine;
                sincos(radians(_Rotation), sine, cosine);
                output.direction = float3(cosine * direction.x - sine * direction.z,
                                          direction.y,
                                          sine * direction.x + cosine * direction.z);
                return output;
            }

            float4 frag(Interpolators input) : SV_Target
            {
                float3 direction = normalize(input.direction);
                float longitude = atan2(direction.x, direction.z + 1e-6);
                float latitude = asin(clamp(direction.y, -1.0, 1.0));
                float2 uv = float2(longitude / (2.0 * UNITY_PI), latitude / UNITY_PI) + 0.5;
                // Explicit gradients keep filtering continuous across the wrapped longitude.
                float2 dx = ddx(uv);
                float2 dy = ddy(uv);
                dx.x -= round(dx.x);
                dy.x -= round(dy.x);
                float3 radiance = max(0.0, tex2Dgrad(_MainTex, uv, dx, dy).rgb * _Exposure);
                float peak = max(radiance.r, max(radiance.g, radiance.b));
                const float knee = 0.58;
                const float headroom = 0.96 - knee;
                float rolledPeak = min(peak, knee) + headroom * (1.0 - exp(-max(0.0, peak - knee) / headroom));
                return float4(radiance * (rolledPeak / max(peak, 1e-5)), 1.0);
            }
            ENDCG
        }
    }
    Fallback Off
}
