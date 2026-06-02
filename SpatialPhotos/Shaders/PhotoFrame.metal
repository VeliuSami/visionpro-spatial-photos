#include <metal_stdlib>
using namespace metal;

struct PhotoFrameUniforms {
    float vignetteStrength;
};

struct VertexIn {
    float3 position [[attribute(0)]];
    float2 uv [[attribute(1)]];
};

struct VertexOut {
    float4 position [[position]];
    float2 uv;
};

vertex VertexOut photoFrameVertex(VertexIn in [[stage_in]],
                                  constant float4x4 &modelViewProjection [[buffer(0)]]) {
    VertexOut out;
    out.position = modelViewProjection * float4(in.position, 1.0);
    out.uv = in.uv;
    return out;
}

fragment float4 photoFrameFragment(VertexOut in [[stage_in]],
                                   texture2d<float> colorTexture [[texture(0)]],
                                   constant PhotoFrameUniforms &uniforms [[buffer(0)]]) {
    constexpr sampler textureSampler(mag_filter::linear, min_filter::linear);
    float4 color = colorTexture.sample(textureSampler, in.uv);

    float2 centered = in.uv - 0.5;
    float vignette = 1.0 - uniforms.vignetteStrength * dot(centered, centered) * 4.0;
    color.rgb *= saturate(vignette);

    return color;
}
