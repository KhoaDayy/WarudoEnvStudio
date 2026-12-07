// Built-in RP old window glass: premultiplied transparent, Fresnel reflection from the reflection probe,
// faint tint, sun specular. No ShadowCaster pass and Fallback Off, so glass never blocks the window light.
// RenderType=Transparent + _Color.a lets the progressive lightmapper treat it as mostly transmissive.
Shader "AfternoonStudy/OldGlass"
{
    Properties
    {
        _Color ("Tint (RGB) / Base Opacity (A)", Color) = (0.92, 0.96, 0.92, 0.08)
        _Reflectivity ("Reflection Strength", Range(0, 1)) = 0.8
        _Smoothness ("Smoothness", Range(0, 1)) = 0.92
        _EdgeOpacity ("Grazing Opacity", Range(0, 1)) = 0.35
        _SpecStrength ("Sun Specular", Range(0, 4)) = 1.5
    }
    SubShader
    {
        Tags { "Queue"="Transparent" "RenderType"="Transparent" "IgnoreProjector"="True" }
        Pass
        {
            Tags { "LightMode"="ForwardBase" }
            Blend One OneMinusSrcAlpha
            ZWrite Off
            Cull Back
            CGPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #pragma multi_compile_fog
            #include "UnityCG.cginc"
            #include "UnityLightingCommon.cginc"

            fixed4 _Color; half _Reflectivity; half _Smoothness; half _EdgeOpacity; half _SpecStrength;

            struct v2f { float4 pos : SV_POSITION; float3 wpos : TEXCOORD0; float3 wn : TEXCOORD1; UNITY_FOG_COORDS(2) };

            v2f vert (appdata_base v)
            {
                v2f o;
                o.pos = UnityObjectToClipPos(v.vertex);
                o.wpos = mul(unity_ObjectToWorld, v.vertex).xyz;
                o.wn = UnityObjectToWorldNormal(v.normal);
                UNITY_TRANSFER_FOG(o, o.pos);
                return o;
            }

            fixed4 frag (v2f i) : SV_Target
            {
                float3 n = normalize(i.wn);
                float3 v = normalize(_WorldSpaceCameraPos - i.wpos);
                half ndv = saturate(abs(dot(n, v)));
                half fres = 0.04 + 0.96 * pow(1 - ndv, 5);
                half rough = 1 - _Smoothness;
                half3 r = reflect(-v, n);
                half4 env = UNITY_SAMPLE_TEXCUBE_LOD(unity_SpecCube0, r, rough * 6.0); // 6 = BiRP UNITY_SPECCUBE_LOD_STEPS
                half3 refl = DecodeHDR(env, unity_SpecCube0_HDR) * fres * _Reflectivity;
                float3 l = normalize(_WorldSpaceLightPos0.xyz);
                float3 h = normalize(l + v);
                half spec = pow(saturate(dot(n, h)), 256 * _Smoothness) * _SpecStrength * saturate(dot(n, l));
                half alpha = saturate(_Color.a + fres * _EdgeOpacity);
                half3 body = _Color.rgb * _Color.a * (ShadeSH9(half4(n, 1)) + _LightColor0.rgb * saturate(dot(n, l)) * 0.25);
                half3 col = body + refl + spec * _LightColor0.rgb;
                fixed4 c = fixed4(col, alpha);
                UNITY_APPLY_FOG_COLOR(i.fogCoord, c, fixed4(0, 0, 0, 0));
                return c;
            }
            ENDCG
        }
    }
    Fallback Off
}
