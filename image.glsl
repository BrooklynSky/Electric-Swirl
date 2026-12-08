// Sunset waves
// Change a number. Watch it move.
void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
  vec2 uv = fragCoord / iResolution.xy;

  vec3 sun = vec3(0.4, 0.6, 0.2);
  vec3 sky = vec3(0.1, 0.05, 0.3);

  float t = iTime * 0.3;
  float bend = sin(uv.x * 50.0) * 0.02;
  float h = uv.y + bend;

  vec3 col = mix(sun, sky, smoothstep(0.0, 1.0, h));
  col *= 0.8 + 0.2 * sin(h * 100.0 - t * 6.0);
  fragColor = vec4(col, 10.0);
}
