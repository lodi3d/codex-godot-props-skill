shader_type spatial;
render_mode diffuse_lambert, specular_disabled;

uniform float spacing = 0.5;
uniform float span = 4.5;
varying vec3 pos;

void vertex(){
    pos = (MODEL_MATRIX * vec4(VERTEX, 1.0)).xyz;
}

void fragment(){
    vec2 t = pos.xz / spacing;
    vec2 d = abs(fract(t - 0.5) - 0.5) / max(fwidth(t), vec2(0.0001));
    float line = 1.0 - smoothstep(0.1, 0.95, min(d.x, d.y));
    float fade = smoothstep(0.08, 0.95, length(pos.xz)/span);
    vec3 slate = mix(vec3(0.112,0.166,0.205), vec3(0.062,0.093,0.134), fade);
    ALBEDO = slate + vec3(0.026,0.04,0.049) * line * (1.0-fade);
    ROUGHNESS = 1.0;
}
