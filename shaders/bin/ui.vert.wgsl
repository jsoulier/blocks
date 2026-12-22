struct type_u002e_UniformBuffer {
    Viewport: vec2<i32>,
    Touch: i32,
    Padding: i32,
    Safe: vec4<i32>,
}

struct VertexOutput {
    @builtin(position) member: vec4<f32>,
    @location(0) member_1: vec2<f32>,
    @location(1) @interpolate(flat) member_2: u32,
}

@group(1) @binding(0) 
var<uniform> UniformBuffer: type_u002e_UniformBuffer;
var<private> global: u32;
var<private> global_1: u32;
var<private> global_2: vec4<f32> = vec4<f32>(0f, 0f, 0f, 1f);
var<private> out_u002e_var_u002e_TEXCOORD0_: vec2<f32>;
var<private> out_u002e_var_u002e_TEXCOORD1_: u32;

fn main_1() {
    var kButtons: array<vec2<f32>, 7>;
    var kPositions: array<vec2<f32>, 6>;
    var phi_97_: bool;
    var phi_133_: f32;
    var phi_146_: vec2<f32>;
    var phi_147_: vec2<f32>;
    var phi_164_: f32;
    var phi_177_: vec2<f32>;
    var phi_178_: vec2<f32>;
    var phi_179_: vec2<f32>;
    var phi_180_: vec2<f32>;
    var phi_181_: vec2<f32>;
    var phi_182_: vec2<f32>;

    kPositions = array<vec2<f32>, 6>(vec2<f32>(0f, 0f), vec2<f32>(1f, 0f), vec2<f32>(0f, 1f), vec2<f32>(0f, 1f), vec2<f32>(1f, 0f), vec2<f32>(1f, 1f));
    kButtons = array<vec2<f32>, 7>(vec2<f32>(60f, 60f), vec2<f32>(156f, 60f), vec2<f32>(60f, 156f), vec2<f32>(156f, 156f), vec2<f32>(-156f, 60f), vec2<f32>(60f, 252f), vec2<f32>(-60f, 60f));
    let _e49 = global;
    let _e50 = global_1;
    let _e52 = UniformBuffer.Viewport;
    let _e53 = vec2<f32>(_e52);
    let _e55 = UniformBuffer.Safe;
    let _e56 = vec4<f32>(_e55);
    let _e58 = (_e53.x * 0.00078125f);
    let _e60 = (_e53.y * 0.0013888889f);
    let _e62 = select(_e60, _e58, (_e58 > _e60));
    phi_97_ = true;
    if (_e50 != 0u) {
        phi_97_ = (_e50 == 1u);
    }
    let _e66 = phi_97_;
    if _e66 {
        let _e67 = (_e53 * 0.5f);
        let _e71 = (select(vec2<f32>(2f, 8f), vec2<f32>(8f, 2f), vec2((_e50 == 0u))) * _e62);
        phi_181_ = (_e67 + _e71);
        phi_182_ = (_e67 - _e71);
    } else {
        if (_e50 == 9u) {
            let _e78 = (_e56.xy + vec2((10f * _e62)));
            let _e83 = UniformBuffer.Touch;
            phi_146_ = (_e78 + vec2((50f * _e62)));
            phi_147_ = _e78;
            if (_e83 != 0i) {
                let _e86 = kButtons[0u];
                if (_e86.x < 0f) {
                    phi_133_ = 0f;
                } else {
                    phi_133_ = _e56.z;
                }
                let _e92 = phi_133_;
                let _e100 = vec2<f32>(((_e56.x + _e92) - (_e86.x * _e62)), (_e56.y + (_e86.y * _e62)));
                let _e102 = vec2((25f * _e62));
                phi_146_ = (_e100 + _e102);
                phi_147_ = (_e100 - _e102);
            }
            let _e106 = phi_146_;
            let _e108 = phi_147_;
            phi_179_ = _e106;
            phi_180_ = _e108;
        } else {
            let _e110 = UniformBuffer.Touch;
            if (_e110 == 0i) {
                phi_177_ = vec2<f32>(0f, 0f);
                phi_178_ = vec2<f32>(0f, 0f);
            } else {
                let _e114 = kButtons[(_e50 - 2u)];
                if (_e114.x < 0f) {
                    phi_164_ = 0f;
                } else {
                    phi_164_ = _e56.z;
                }
                let _e120 = phi_164_;
                let _e128 = vec2<f32>(((_e56.x + _e120) - (_e114.x * _e62)), (_e56.y + (_e114.y * _e62)));
                let _e130 = vec2((40f * _e62));
                phi_177_ = (_e128 + _e130);
                phi_178_ = (_e128 - _e130);
            }
            let _e134 = phi_177_;
            let _e136 = phi_178_;
            phi_179_ = _e134;
            phi_180_ = _e136;
        }
        let _e138 = phi_179_;
        let _e140 = phi_180_;
        phi_181_ = _e138;
        phi_182_ = _e140;
    }
    let _e142 = phi_181_;
    let _e144 = phi_182_;
    let _e146 = kPositions[_e49];
    let _e150 = (((mix(_e144, _e142, _e146) / _e53) * 2f) - vec2<f32>(1f, 1f));
    let _e156 = kPositions[_e49][0i];
    let _e159 = kPositions[_e49][1i];
    global_2 = vec4<f32>(_e150.x, _e150.y, 0f, 1f);
    out_u002e_var_u002e_TEXCOORD0_ = vec2<f32>(_e156, (1f - _e159));
    out_u002e_var_u002e_TEXCOORD1_ = _e50;
    return;
}

@vertex 
fn main(@builtin(vertex_index) param: u32, @builtin(instance_index) param_1: u32) -> VertexOutput {
    global = param;
    global_1 = param_1;
    main_1();
    let _e7 = global_2;
    let _e8 = out_u002e_var_u002e_TEXCOORD0_;
    let _e9 = out_u002e_var_u002e_TEXCOORD1_;
    return VertexOutput(_e7, _e8, _e9);
}
