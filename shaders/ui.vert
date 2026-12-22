#include "shader.hlsl"

cbuffer UniformBuffer : register(b0, space1)
{
    int2 Viewport;
    int Touch;
    int Padding;
    int4 Safe;
};

struct Input
{
    uint VertexID : SV_VertexID;
    uint InstanceID : SV_InstanceID;
};

struct Output
{
    float4 Position : SV_Position;
    float2 Texcoord : TEXCOORD0;
    nointerpolation uint Instance : TEXCOORD1;
};

static const float2 kPositions[6] =
{
    float2(0.0f, 0.0f),
    float2(1.0f, 0.0f),
    float2(0.0f, 1.0f),
    float2(0.0f, 1.0f),
    float2(1.0f, 0.0f),
    float2(1.0f, 1.0f),
};

static const float2 kButtons[UI_BUTTON_COUNT] =
{
    float2(UI_BUTTON_PLACE_X, UI_BUTTON_PLACE_Y),
    float2(UI_BUTTON_BREAK_X, UI_BUTTON_BREAK_Y),
    float2(UI_BUTTON_JUMP_X, UI_BUTTON_JUMP_Y),
    float2(UI_BUTTON_SPRINT_X, UI_BUTTON_SPRINT_Y),
    float2(UI_BUTTON_BLOCK_NEXT_X, UI_BUTTON_BLOCK_NEXT_Y),
    float2(UI_BUTTON_CONTROLLER_X, UI_BUTTON_CONTROLLER_Y),
    float2(UI_BUTTON_BLOCK_PREV_X, UI_BUTTON_BLOCK_PREV_Y),
};

static float2 GetCenter(uint index, float4 safe, float scale)
{
    float2 offset = kButtons[index];
    float x = UI_BUTTON_CENTER_X(safe.x, safe.z, offset.x, scale);
    float y = UI_BUTTON_CENTER_Y(safe.y, offset.y, scale);
    return float2(x, y);
}

Output main(Input input)
{
    float2 viewport = float2(Viewport);
    float4 safe = float4(Safe);
    float scale = UI_SCALE(viewport.x, viewport.y);
    float2 minimum;
    float2 maximum;
    Output output;
    output.Instance = input.InstanceID;
    if (input.InstanceID == UI_INSTANCE_CROSSHAIR_X || input.InstanceID == UI_INSTANCE_CROSSHAIR_Y)
    {
        float2 center = viewport * 0.5f;
        float2 size = float2(UI_CROSSHAIR_WIDTH, UI_CROSSHAIR_HEIGHT);
        size = input.InstanceID == UI_INSTANCE_CROSSHAIR_X ? size.xy : size.yx;
        minimum = center - size * scale;
        maximum = center + size * scale;
    }
    else if (input.InstanceID == UI_INSTANCE_BLOCK)
    {
        minimum = safe.xy + UI_BLOCK_MARGIN * scale;
        maximum = minimum + UI_BLOCK_SIZE * scale;
        if (Touch)
        {
            float2 center = GetCenter(UI_BUTTON_PLACE, safe, scale);
            minimum = center - UI_BLOCK_SIZE * 0.5f * scale;
            maximum = center + UI_BLOCK_SIZE * 0.5f * scale;
        }
    }
    else if (!Touch)
    {
        minimum = float2(0.0f, 0.0f);
        maximum = float2(0.0f, 0.0f);
    }
    else
    {
        float2 center = GetCenter(input.InstanceID - UI_INSTANCE_BUTTON, safe, scale);
        minimum = center - UI_BUTTON_SIZE * 0.5f * scale;
        maximum = center + UI_BUTTON_SIZE * 0.5f * scale;
    }
    float2 position = lerp(minimum, maximum, kPositions[input.VertexID]);
    position = position / viewport * 2.0f - 1.0f;
    output.Position = float4(position, 0.0f, 1.0f);
    output.Texcoord = float2(kPositions[input.VertexID].x, 1.0f - kPositions[input.VertexID].y);
    return output;
}
