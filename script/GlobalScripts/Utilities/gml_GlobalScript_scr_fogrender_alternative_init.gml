function scr_fogrender_alternative_init()
{
    uNoiseTex = shader_get_sampler_index(shd_fog_alt, "uNoiseTex");
    uNoiseScale = shader_get_uniform(shd_fog_alt, "uNoiseScale");
    uNoiseOffset = shader_get_uniform(shd_fog_alt, "uNoiseOffset");
    uNoiseStrength = shader_get_uniform(shd_fog_alt, "uNoiseStrength");
    uTexel = shader_get_uniform(shd_fog_alt, "uTexel");
    uThreshold = shader_get_uniform(shd_fog_alt, "uThreshold");
    uDith = shader_get_uniform(shd_fog_alt, "uDith");
    uAlpha = shader_get_uniform(shd_fog_alt, "uAlpha");
}
