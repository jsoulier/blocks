struct type_u002e_UniformBuffer {
    Block: u32,
}

@group(2) @binding(0) 
var atlasTexture: texture_2d_array<f32>;
@group(2) @binding(1) 
var atlasSampler: sampler;
@group(2) @binding(2) 
var buttonTexture: texture_2d_array<f32>;
@group(2) @binding(3) 
var buttonSampler: sampler;
@group(3) @binding(0) 
var<uniform> UniformBuffer: type_u002e_UniformBuffer;
var<private> in_u002e_var_u002e_TEXCOORD0_1: vec2<f32>;
var<private> in_u002e_var_u002e_TEXCOORD1_1: u32;
var<private> out_u002e_var_u002e_SV_Target0_: vec4<f32>;

fn main_1() {
    var phi_48_: bool;
    var phi_73_: vec4<f32>;

    let _e17 = in_u002e_var_u002e_TEXCOORD0_1;
    let _e18 = in_u002e_var_u002e_TEXCOORD1_1;
    switch bitcast<i32>(0u) {
        default: {
            phi_48_ = true;
            if (_e18 != 0u) {
                phi_48_ = (_e18 == 1u);
            }
            let _e23 = phi_48_;
            if _e23 {
                phi_73_ = vec4<f32>(1f, 1f, 1f, 1f);
                break;
            }
            if (_e18 == 9u) {
                let _e26 = UniformBuffer.Block;
                let _e30 = vec3<f32>(_e17.x, _e17.y, f32(_e26));
                let _e36 = textureSampleLevel(atlasTexture, atlasSampler, vec2<f32>(_e30.x, _e30.y), i32(_e30.z), 0f);
                phi_73_ = _e36;
                break;
            }
            let _e41 = vec3<f32>(_e17.x, _e17.y, f32((_e18 - 2u)));
            let _e47 = textureSampleLevel(buttonTexture, buttonSampler, vec2<f32>(_e41.x, _e41.y), i32(_e41.z), 0f);
            phi_73_ = _e47;
            break;
        }
    }
    let _e49 = phi_73_;
    out_u002e_var_u002e_SV_Target0_ = _e49;
    return;
}

@fragment 
fn main(@location(0) in_u002e_var_u002e_TEXCOORD0_: vec2<f32>, @location(1) @interpolate(flat) in_u002e_var_u002e_TEXCOORD1_: u32) -> @location(0) vec4<f32> {
    in_u002e_var_u002e_TEXCOORD0_1 = in_u002e_var_u002e_TEXCOORD0_;
    in_u002e_var_u002e_TEXCOORD1_1 = in_u002e_var_u002e_TEXCOORD1_;
    main_1();
    let _e5 = out_u002e_var_u002e_SV_Target0_;
    return _e5;
}
