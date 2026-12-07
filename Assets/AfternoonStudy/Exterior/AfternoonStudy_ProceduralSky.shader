Shader "AfternoonStudy/Exterior/ProceduralSky"
{
    Properties
    {
        _Horizon ("Horizon", Color) = (0.81, 0.86, 0.88, 1)
        _Zenith ("Zenith", Color) = (0.39, 0.61, 0.80, 1)
        _SunHaze ("Sunward haze", Color) = (0.98, 0.84, 0.67, 1)
        _CloudColor ("High clouds", Color) = (0.94, 0.94, 0.91, 1)
        _Ground ("Below the horizon", Color) = (0.48, 0.46, 0.42, 1)
        _SunDirection ("Direction to the baked key", Vector) = (-0.946, 0.309, 0.099, 0)
        _SolarGlow ("Solar glow", Range(0, 0.5)) = 0.11
        _CirrusOpacity ("Cirrus opacity", Range(0, 1)) = 0.54
        _Exposure ("Exposure multiplier", Range(0, 3)) = 1.1
    }

    SubShader
    {
        Tags { "Queue"="Background" "RenderType"="Background" "IgnoreProjector"="True" "PreviewType"="Skybox" }
        Cull Off
        ZWrite Off

        Pass
        {
            CGPROGRAM
            #pragma target 3.0
            #pragma vertex Vert
            #pragma fragment Frag
            #include "UnityCG.cginc"

            // 0: beauty, 1: cirrus mask, 2: solar glow.
            #define SKY_DEBUG 0

            float4 _Horizon, _Zenith, _SunHaze, _CloudColor, _Ground, _SunDirection;
            float _SolarGlow, _CirrusOpacity, _Exposure;

            struct Varyings
            {
                float4 clipPosition : SV_POSITION;
                float3 worldDirection : TEXCOORD0;
            };

            Varyings Vert(appdata_base input)
            {
                Varyings output;
                output.clipPosition = UnityObjectToClipPos(input.vertex);
                output.worldDirection = mul((float3x3)unity_ObjectToWorld, input.vertex.xyz);
                return output;
            }

            float Hash(float2 cell)
            {
                float3 p = frac(cell.xyx * 0.1031);
                p += dot(p, p.yzx + 33.33);
                return frac((p.x + p.y) * p.z);
            }

            float ValueNoise(float2 samplePosition)
            {
                float2 cell = floor(samplePosition);
                float2 f = frac(samplePosition);
                f = f * f * (3.0 - 2.0 * f);
                float bottom = lerp(Hash(cell), Hash(cell + float2(1, 0)), f.x);
                float top = lerp(Hash(cell + float2(0, 1)), Hash(cell + 1.0), f.x);
                return lerp(bottom, top, f.y);
            }

            float CirrusMask(float3 direction)
            {
                // Sample a horizontal cloud layer in world directions. Broad,
                // stretched noise defines the wisps and higher octaves break the edges.
                float height = direction.y;
                if (height <= 0.045)
                    return 0.0;

                float2 layer = direction.xz / (height + 0.13);
                float2 wind = float2(0.83, 0.56);
                float2 p = float2(dot(layer, wind), dot(layer, float2(-wind.y, wind.x)));
                p = p * float2(0.83, 3.5) + float2(4.2, 12.7);
                float density = 0.57 * ValueNoise(p)
                              + 0.29 * ValueNoise(p * 2.07 + 8.4)
                              + 0.14 * ValueNoise(p * 4.31 + 17.6);
                return smoothstep(0.60, 0.79, density) * smoothstep(0.045, 0.20, height);
            }

            float4 Frag(Varyings input) : SV_Target
            {
                float3 direction = normalize(input.worldDirection);
                float altitude = max(0.0, direction.y);
                float horizonFalloff = exp2(-4.8 * altitude);
                float horizontalSun = saturate(dot(normalize(direction.xz + 1e-5), normalize(_SunDirection.xz)));
                float haze = pow(horizontalSun, 4.0) * horizonFalloff;
                float3 sky = lerp(_Zenith.rgb, _Horizon.rgb, horizonFalloff);
                sky = lerp(sky, _SunHaze.rgb, 0.72 * haze);
                sky = lerp(sky, _Ground.rgb, smoothstep(0.0, 0.38, -direction.y));

                float sunCosine = saturate(dot(direction, normalize(_SunDirection.xyz)));
                float glow = pow(sunCosine, 36.0) * _SolarGlow;
                sky += _SunHaze.rgb * glow;

                float cirrus = CirrusMask(direction);
                float3 cloud = lerp(_CloudColor.rgb, _SunHaze.rgb, haze * 0.25);
                sky = lerp(sky, cloud, cirrus * _CirrusOpacity);

                #if SKY_DEBUG == 1
                    return float4(cirrus.xxx, 1.0);
                #elif SKY_DEBUG == 2
                    return float4(glow.xxx, 1.0);
                #else
                    return float4(sky * _Exposure, 1.0);
                #endif
            }
            ENDCG
        }
    }
    Fallback Off
}
