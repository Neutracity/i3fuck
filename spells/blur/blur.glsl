#version 330

in vec2 texcoord;
uniform sampler2D tex;

vec4 default_post_processing(vec4 c);

const int R = 3;          
const float SIGMA = 2.0;  

vec4 window_shader() {
    ivec2 size = textureSize(tex, 0);
    vec4 sum = vec4(0.0);
    float wsum = 0.0;
    for (int x = -R; x <= R; x++) {
        for (int y = -R; y <= R; y++) {
            float w = exp(-float(x * x + y * y) / (2.0 * SIGMA * SIGMA));
            ivec2 p = clamp(ivec2(texcoord) + ivec2(x, y), ivec2(0), size - 1);
            sum += texelFetch(tex, p, 0) * w;
            wsum += w;
        }
    }
    return default_post_processing(sum / wsum);
}
