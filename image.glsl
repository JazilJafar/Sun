
void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = fragCoord / iResolution.xy;
    float aspect = iResolution.x / iResolution.y;
    vec2 mouse = iMouse.xy / iResolution.xy;
    if (iMouse.x <= 0.0) mouse = vec2(0.5, 0.45);

    vec3 sunCol = vec3(0.9, 0.7, 0.2);
    vec3 skyCol = vec3(0.85, 0.05, 0.35);
    vec3 seaCol = vec3(0.1, 0.05, 0.25);

    float t = iTime * 0.4;
    float wave1 = sin(uv.x * 40.0 + t * 2.0) * 0.02;
    float wave2 = sin(uv.x * 100.0 - t * 3.0) * 0.01;
    float bend = wave1 + wave2;
    
    float h = uv.y + bend;
    vec3 col = mix(sunCol, skyCol, smoothstep(0.7, 0.8, h));
    vec2 sunPos = vec2(mouse.x * aspect, mouse.y);
    vec2 pixelPos = vec2(uv.x * aspect, uv.y + bend * 0.5); 
    float dist = length(pixelPos - sunPos);
    
    float sunDisc = smoothstep(0.18, 0.175, dist); 
    float sunGlow = exp(-dist * 100.0) * 0.9;
    col += sunCol * (sunDisc + sunGlow);
    col *= 0.85 + 0.15 * sin(h * 80.0 - t * 6.0);
    if (h < 0.35) {
        float waterRipple = sin(uv.x * 190.0 + sin(uv.y * 100.0 + t * 4.0) * 5.0);
        col = mix(seaCol, col * 0.7, smoothstep(0.0, 0.35, h));
        col += sunCol * smoothstep(0.9, 1.0, waterRipple) * 0.15;
    }
    float grain = fract(sin(dot(uv, vec2(12.9898, 78.233))) * 53758.5453);
    col += (grain - 0.5) * 0.02;

    fragColor = vec4(col, 2.0);
}
