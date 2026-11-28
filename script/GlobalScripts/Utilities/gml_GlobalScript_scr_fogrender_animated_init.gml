function scr_fogrender_animated_init()
{
    isFogAnimated = true;
    isFogAnimUpdate = false;
    fogAnim = -1;
    upperFogAnim = -1;
    fogAnimFrame = 0;
    u_fog_prev = shader_get_sampler_index(shd_foganim, "u_fog_prev");
    u_anim = shader_get_uniform(shd_foganim, "u_anim");
    u_scale = shader_get_uniform(shd_foganim, "u_scale");
    u_amplitude = shader_get_uniform(shd_foganim, "u_amplitude");
    u_smooth = shader_get_uniform(shd_foganim, "u_smooth");
    u_threshold = shader_get_uniform(shd_foganim, "u_threshold");
    u_threshold2 = shader_get_uniform(shd_foganim, "u_threshold2");
    u_texel = shader_get_uniform(shd_foganim, "u_texel");
    
    fog_anim_update = function()
    {
        isFogAnimUpdate = true;
        fogAnimFrame = 0;
    };
    
    fog_anim_animate = function()
    {
    };
    
    fog_anim_surface_validate = function()
    {
        if (!surface_exists(fogAnim))
            fogAnim = surface_create(FogWidth, FogHeight);
        
        if (!surface_exists(upperFogAnim))
            upperFogAnim = surface_create(FogWidth, FogHeight);
    };
    
    fog_anim_surface_update = function()
    {
        if (surface_exists(fog))
        {
            surface_set_target(fogAnim);
            draw_clear_alpha(c_black, 0);
            draw_surface(fog, 0, 0);
            __surface_reset_target();
        }
        
        if (surface_exists(upperFog))
        {
            surface_set_target(upperFogAnim);
            draw_clear_alpha(c_black, 0);
            draw_surface(upperFog, 0, 0);
            __surface_reset_target();
        }
    };
    
    fog_anim_shader_uniforms = function(arg0)
    {
        texture_set_stage(u_fog_prev, surface_get_texture(arg0));
        shader_set_uniform_f(u_anim, fogAnimFrame);
    };
}
