// 03_NoiseDissolve — Procedural FBM noise dissolve with glowing fire edge
// License: CC0 1.0 Public Domain | Compatible with Unity URP 2D & SRP Batcher
Shader "RetroCombat2D/03_NoiseDissolve"
{
    Properties
    {
        [PerRendererData] _MainTex ("Sprite Texture", 2D) = "white" {}
        _Color ("Tint", Color) = (1,1,1,1)
        _DissolveAmount ("Dissolve Progress", Range(0, 1)) = 0.42
        _NoiseScale ("Noise Scale", Range(2, 32)) = 12.0
        _EdgeWidth ("Burn Edge Width", Range(0.01, 0.3)) = 0.10
        _BurnColor ("Burn Edge Color", Color) = (1, 0.42, 0.17, 1)
        _CoreColor ("Hot Core Color", Color) = (1, 0.92, 0.55, 1)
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
                float  _DissolveAmount;
                float  _NoiseScale;
                float  _EdgeWidth;
                half4  _BurnColor;
                half4  _CoreColor;
            CBUFFER_END

float hash21(float2 p) {
    p = frac(p * float2(123.34, 456.21));
    p += dot(p, p + 45.32);
    return frac(p.x * p.y);
}

float vnoise(float2 p) {
    float2 i = floor(p);
    float2 f = frac(p);
    f = f * f * (3.0 - 2.0 * f);
    float a = hash21(i);
    float b = hash21(i + float2(1.0, 0.0));
    float c = hash21(i + float2(0.0, 1.0));
    float d = hash21(i + float2(1.0, 1.0));
    return lerp(lerp(a, b, f.x), lerp(c, d, f.x), f.y);
}

float fbm(float2 p) {
    float v = 0.0;
    float a = 0.5;
    for (int i = 0; i < 4; i++) {
        v += a * vnoise(p);
        p *= 2.03;
        a *= 0.5;
    }
    return v;
}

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
                float2 nuv = floor(uv / max(texel, 1e-5)) * texel;
                float n = fbm(nuv * _NoiseScale);
                float thresh = _DissolveAmount * (1.0 + _EdgeWidth);
                clip(n - (thresh - _EdgeWidth));
                float ef = 1.0 - smoothstep(thresh - _EdgeWidth, thresh, n);
                half3 fire = lerp(_BurnColor.rgb, _CoreColor.rgb, ef * ef);
                tex.rgb = lerp(tex.rgb, fire * 1.45, step(0.05, ef) * step(0.01, _DissolveAmount));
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
                float  _DissolveAmount;
                float  _NoiseScale;
                float  _EdgeWidth;
                half4  _BurnColor;
                half4  _CoreColor;
            CBUFFER_END

float hash21(float2 p) {
    p = frac(p * float2(123.34, 456.21));
    p += dot(p, p + 45.32);
    return frac(p.x * p.y);
}

float vnoise(float2 p) {
    float2 i = floor(p);
    float2 f = frac(p);
    f = f * f * (3.0 - 2.0 * f);
    float a = hash21(i);
    float b = hash21(i + float2(1.0, 0.0));
    float c = hash21(i + float2(0.0, 1.0));
    float d = hash21(i + float2(1.0, 1.0));
    return lerp(lerp(a, b, f.x), lerp(c, d, f.x), f.y);
}

float fbm(float2 p) {
    float v = 0.0;
    float a = 0.5;
    for (int i = 0; i < 4; i++) {
        v += a * vnoise(p);
        p *= 2.03;
        a *= 0.5;
    }
    return v;
}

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
                float2 nuv = floor(uv / max(texel, 1e-5)) * texel;
                float n = fbm(nuv * _NoiseScale);
                float thresh = _DissolveAmount * (1.0 + _EdgeWidth);
                clip(n - (thresh - _EdgeWidth));
                float ef = 1.0 - smoothstep(thresh - _EdgeWidth, thresh, n);
                half3 fire = lerp(_BurnColor.rgb, _CoreColor.rgb, ef * ef);
                tex.rgb = lerp(tex.rgb, fire * 1.45, step(0.05, ef) * step(0.01, _DissolveAmount));
                return tex;
            }
            ENDHLSL
        }
    }
}
