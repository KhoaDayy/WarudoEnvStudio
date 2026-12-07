// Built-in RP alpha-blended particles with an optional feather at the two window shafts.
Shader "AfternoonStudy/AtmosphereParticles"
{
    Properties
    {
        _MainTex ("Particle mask", 2D) = "white" {}
        _TintColor ("Tint", Color) = (0.5, 0.5, 0.5, 0.5)
        _UseShaftFade ("Fade near shaft edges", Float) = 0
        _Shaft1Center ("Window 1 center in shaft coordinates", Vector) = (-2.55, 2.79, -0.15, 0)
        _Shaft1Extent ("Window 1 half extents", Vector) = (0.55, 0.25, 0.095, 0)
        _Shaft2Center ("Window 2 center in shaft coordinates", Vector) = (-1.63, 1.86, 2.4, 0)
        _Shaft2Extent ("Window 2 half extents", Vector) = (1.42, 0.46, 0.50, 0)
    }

    SubShader
    {
        Tags { "Queue"="Transparent" "RenderType"="Transparent" "IgnoreProjector"="True" }
        Cull Off
        ZWrite Off
        ZTest LEqual
        Blend SrcAlpha OneMinusSrcAlpha
        ColorMask RGB

        Pass
        {
            CGPROGRAM
            #pragma target 3.0
            #pragma vertex vert
            #pragma fragment frag
            #include "UnityCG.cginc"

            sampler2D _MainTex;
            float4 _MainTex_ST;
            half4 _TintColor;
            float _UseShaftFade;
            float4 _Shaft1Center, _Shaft1Extent, _Shaft2Center, _Shaft2Extent;

            struct ParticleVertex
            {
                float4 position : POSITION;
                half4 color : COLOR;
                float2 uv : TEXCOORD0;
            };

            struct Interpolators
            {
                float4 position : SV_POSITION;
                half4 color : COLOR;
                float2 uv : TEXCOORD0;
                float3 shaftPosition : TEXCOORD1;
            };

            Interpolators vert(ParticleVertex input)
            {
                Interpolators output;
                output.position = UnityObjectToClipPos(input.position);
                output.color = input.color * _TintColor * 2.0h;
                output.uv = TRANSFORM_TEX(input.uv, _MainTex);
                float3 world = mul(unity_ObjectToWorld, input.position).xyz;
                float distanceFromWindow = world.x + 3.34;
                // Project the sample back toward the window plane along Euler (18, 96, 0).
                output.shaftPosition = world + float3(0.0, 0.3267, 0.1051) * distanceFromWindow;
                return output;
            }

            float ShaftWeight(float3 position, float3 center, float3 extent)
            {
                float3 relative = abs(position - center) / extent;
                float3 feather = 1.0 - smoothstep(float3(0.45, 0.42, 0.45), 1.0, relative);
                return feather.x * feather.y * feather.z;
            }

            half4 frag(Interpolators input) : SV_Target
            {
                half4 color = tex2D(_MainTex, input.uv) * input.color;
                if (_UseShaftFade > 0.5)
                {
                    float window1 = ShaftWeight(input.shaftPosition, _Shaft1Center.xyz, _Shaft1Extent.xyz);
                    float window2 = ShaftWeight(input.shaftPosition, _Shaft2Center.xyz, _Shaft2Extent.xyz);
                    color.a *= max(window1, window2);
                }
                color.a = saturate(color.a);
                return color;
            }
            ENDCG
        }
    }
    Fallback Off
}
