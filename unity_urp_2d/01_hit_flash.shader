// 01_HitFlash — Instant white/colored damage hit flash with optional rim boost
// License: CC0 1.0 Public Domain | Compatible with Unity URP 2D & SRP Batcher
Shader "RetroCombat2D/01_HitFlash"
{
    Properties
    {
        [PerRendererData] _MainTex ("Sprite Texture", 2D) = "white" {}
        _Color ("Tint", Color) = (1,1,1,1)
        _FlashColor ("Flash Color", Color) = (1,1,1,1)
        _FlashAmount ("Flash Amount", Range(0, 1)) = 0.85
        _PulseSpeed ("Pulse Speed", Range(0, 20)) = 0.0
        _RimBoost ("Rim Boost", Range(0, 1)) = 0.25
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
                half4  _FlashColor;
                float  _FlashAmount;
                float  _PulseSpeed;
                float  _RimBoost;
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
                half4 tex = SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, uv) * IN.color;
                float pulse = _PulseSpeed > 0.01 ? (0.5 + 0.5 * sin(t * _PulseSpeed)) : 1.0;
                float amt = saturate(_FlashAmount * pulse);
                float edge = 0.0;
                if (_RimBoost > 0.01 && tex.a > 0.1) {
                    float aU = SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, uv + float2(0, texel.y)).a;
                    float aD = SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, uv - float2(0, texel.y)).a;
                    float aL = SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, uv - float2(texel.x, 0)).a;
                    float aR = SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, uv + float2(texel.x, 0)).a;
                    edge = saturate(1.0 - min(min(aU, aD), min(aL, aR)));
                }
                tex.rgb = lerp(tex.rgb, _FlashColor.rgb, saturate(amt + edge * _RimBoost * amt));
                return tex;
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
                half4  _FlashColor;
                float  _FlashAmount;
                float  _PulseSpeed;
                float  _RimBoost;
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
                half4 tex = SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, uv) * IN.color;
                float pulse = _PulseSpeed > 0.01 ? (0.5 + 0.5 * sin(t * _PulseSpeed)) : 1.0;
                float amt = saturate(_FlashAmount * pulse);
                float edge = 0.0;
                if (_RimBoost > 0.01 && tex.a > 0.1) {
                    float aU = SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, uv + float2(0, texel.y)).a;
                    float aD = SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, uv - float2(0, texel.y)).a;
                    float aL = SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, uv - float2(texel.x, 0)).a;
                    float aR = SAMPLE_TEXTURE2D(_MainTex, sampler_MainTex, uv + float2(texel.x, 0)).a;
                    edge = saturate(1.0 - min(min(aU, aD), min(aL, aR)));
                }
                tex.rgb = lerp(tex.rgb, _FlashColor.rgb, saturate(amt + edge * _RimBoost * amt));
                return tex;
            }
            ENDHLSL
        }
    }
}
