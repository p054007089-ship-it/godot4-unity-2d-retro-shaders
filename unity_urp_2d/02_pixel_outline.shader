// 02_PixelOutline — 8-direction crisp pixel-art outline with pulse modulation
// License: CC0 1.0 Public Domain | Compatible with Unity URP 2D & SRP Batcher
Shader "RetroCombat2D/02_PixelOutline"
{
    Properties
    {
        [PerRendererData] _MainTex ("Sprite Texture", 2D) = "white" {}
        _Color ("Tint", Color) = (1,1,1,1)
        _OutlineColor ("Outline Color", Color) = (0.22, 0.95, 0.72, 1)
        _OutlineWidth ("Outline Width (px)", Range(1, 4)) = 1
        _IncludeCorners ("Include Corners (0/1)", Range(0, 1)) = 1
        _PulseStrength ("Pulse Strength", Range(0, 1)) = 0.35
    }

    SubShader
    {
        Tags
        {
            "RenderPipeline" = "UniversalPipeline"
            "RenderType" = "Transparent"
            "Queue" = "Transparent"
            "CanUseSpriteAtlas" = "True"
        }

        Blend SrcAlpha OneMinusSrcAlpha
        Cull Off
        ZWrite Off

        Pass
        {
            Name "Universal2D"
            Tags { "LightMode" = "Universal2D" }
            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            struct Attributes {
                float3 positionOS : POSITION;
                float4 color      : COLOR;
                float2 uv         : TEXCOORD0;
            };

            struct Varyings {
                float4 positionCS : SV_POSITION;
                half4  color      : COLOR;
                float2 uv         : TEXCOORD0;
            };

            TEXTURE2D(_MainTex);
            SAMPLER(sampler_MainTex);

            CBUFFER_START(UnityPerMaterial)
                float4 _MainTex_ST;
                float4 _MainTex_TexelSize;
                half4  _Color;
                half4  _OutlineColor;
                float  _OutlineWidth;
                float  _IncludeCorners;
                float  _PulseStrength;
            CBUFFER_END


            Varyings vert(Attributes IN) {
                Varyings OUT;
                float3 posOS = IN.positionOS;
                float2 uv = TRANSFORM_TEX(IN.uv, _MainTex);
                float t = _Time.y;

                OUT.positionCS = TransformObjectToHClip(posOS);
                OUT.uv = uv;
                OUT.color = IN.color * _Color;
                return OUT;
            }

            half4 frag(Varyings IN) : SV_Target {
                float2 uv = IN.uv;
                float t = _Time.y;
                float2 texel = _MainTex_TexelSize.xy;
                half4 baseCol = SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, uv) * IN.color;
                float2 stepUV = texel * _OutlineWidth;
                float a = 0.0;
                a = max(a, SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, uv + float2( stepUV.x, 0)).a);
                a = max(a, SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, uv + float2(-stepUV.x, 0)).a);
                a = max(a, SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, uv + float2(0,  stepUV.y)).a);
                a = max(a, SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, uv + float2(0, -stepUV.y)).a);
                if (_IncludeCorners > 0.5) {
                    a = max(a, SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, uv + float2( stepUV.x,  stepUV.y)).a);
                    a = max(a, SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, uv + float2(-stepUV.x,  stepUV.y)).a);
                    a = max(a, SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, uv + float2( stepUV.x, -stepUV.y)).a);
                    a = max(a, SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, uv + float2(-stepUV.x, -stepUV.y)).a);
                }
                float pulse = 1.0 - _PulseStrength * 0.4 * (0.5 + 0.5 * sin(t * 4.5));
                float mask = step(0.1, a) * (1.0 - step(0.1, baseCol.a));
                half4 lineCol = half4(_OutlineColor.rgb * pulse, _OutlineColor.a);
                return lerp(baseCol, lineCol, mask);
            }
            ENDHLSL
        }

        Pass
        {
            Name "SpriteUnlit"
            Tags { "LightMode" = "UniversalForward" }
            HLSLPROGRAM
            #pragma vertex vert
            #pragma fragment frag
            #include "Packages/com.unity.render-pipelines.universal/ShaderLibrary/Core.hlsl"

            struct Attributes {
                float3 positionOS : POSITION;
                float4 color      : COLOR;
                float2 uv         : TEXCOORD0;
            };

            struct Varyings {
                float4 positionCS : SV_POSITION;
                half4  color      : COLOR;
                float2 uv         : TEXCOORD0;
            };

            TEXTURE2D(_MainTex);
            SAMPLER(sampler_MainTex);

            CBUFFER_START(UnityPerMaterial)
                float4 _MainTex_ST;
                float4 _MainTex_TexelSize;
                half4  _Color;
                half4  _OutlineColor;
                float  _OutlineWidth;
                float  _IncludeCorners;
                float  _PulseStrength;
            CBUFFER_END


            Varyings vert(Attributes IN) {
                Varyings OUT;
                float3 posOS = IN.positionOS;
                float2 uv = TRANSFORM_TEX(IN.uv, _MainTex);
                float t = _Time.y;

                OUT.positionCS = TransformObjectToHClip(posOS);
                OUT.uv = uv;
                OUT.color = IN.color * _Color;
                return OUT;
            }

            half4 frag(Varyings IN) : SV_Target {
                float2 uv = IN.uv;
                float t = _Time.y;
                float2 texel = _MainTex_TexelSize.xy;
                half4 baseCol = SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, uv) * IN.color;
                float2 stepUV = texel * _OutlineWidth;
                float a = 0.0;
                a = max(a, SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, uv + float2( stepUV.x, 0)).a);
                a = max(a, SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, uv + float2(-stepUV.x, 0)).a);
                a = max(a, SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, uv + float2(0,  stepUV.y)).a);
                a = max(a, SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, uv + float2(0, -stepUV.y)).a);
                if (_IncludeCorners > 0.5) {
                    a = max(a, SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, uv + float2( stepUV.x,  stepUV.y)).a);
                    a = max(a, SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, uv + float2(-stepUV.x,  stepUV.y)).a);
                    a = max(a, SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, uv + float2( stepUV.x, -stepUV.y)).a);
                    a = max(a, SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, uv + float2(-stepUV.x, -stepUV.y)).a);
                }
                float pulse = 1.0 - _PulseStrength * 0.4 * (0.5 + 0.5 * sin(t * 4.5));
                float mask = step(0.1, a) * (1.0 - step(0.1, baseCol.a));
                half4 lineCol = half4(_OutlineColor.rgb * pulse, _OutlineColor.a);
                return lerp(baseCol, lineCol, mask);
            }
            ENDHLSL
        }
    }
}
