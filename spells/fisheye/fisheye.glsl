#version 330
in vec2 texcoord;
uniform sampler2D tex;

vec4 default_post_processing(vec4 c);

const float PI = 3.1415926535;

vec4 window_shader() {
    vec2 size = vec2(textureSize(tex, 0));
    vec2 Vertex_UV = texcoord / size;

    float aperture = 178.0;
    float apertureHalf = 0.5 * aperture * (PI / 180.0);
    float maxFactor = sin(apertureHalf);

    vec2 uv;
    vec2 xy = 2.0 * Vertex_UV - 1.0;
    float d = length(xy);
    if (d < (2.0 - maxFactor)) {
        d = length(xy * maxFactor);
        float z = sqrt(1.0 - d * d);
        float r = atan(d, z) / PI;
        float phi = atan(xy.y, xy.x);
        uv = vec2(r * cos(phi) + 0.5, r * sin(phi) + 0.5);
    } else {
        uv = Vertex_UV;
    }

    vec4 c = texture(tex, clamp(uv, vec2(0.0), vec2(1.0)));
    return default_post_processing(c);
}
