#include "shader.hlsl"

BINDING(0, 2) Texture2DArray<float4> atlasTexture : register(t0, space2);
BINDING(1, 2) SamplerState atlasSampler : register(s0, space2);
BINDING(2, 2) Texture2DArray<float4> buttonTexture : register(t1, space2);
BINDING(3, 2) SamplerState buttonSampler : register(s1, space2);

cbuffer UniformBuffer : register(b0, space3)
{
    uint Block;
};

struct Input
{
    float2 Texcoord : TEXCOORD0;
    nointerpolation uint Instance : TEXCOORD1;
};

float4 main(Input input) : SV_Target0
{
    if (input.Instance == UI_INSTANCE_CROSSHAIR_X || input.Instance == UI_INSTANCE_CROSSHAIR_Y)
    {
        return float4(1.0f, 1.0f, 1.0f, 1.0f);
    }
    if (input.Instance == UI_INSTANCE_BLOCK)
    {
        return atlasTexture.SampleLevel(atlasSampler, float3(input.Texcoord, Block), 0.0f);
    }
    uint index = input.Instance - UI_INSTANCE_BUTTON;
    return buttonTexture.SampleLevel(buttonSampler, float3(input.Texcoord, index), 0.0f);
}
