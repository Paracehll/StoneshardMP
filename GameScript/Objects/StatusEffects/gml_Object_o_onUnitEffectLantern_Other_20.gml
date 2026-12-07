if (useMask)
{
    var _blendmodeNormalPrevious = gpu_get_blendmode_normal();
    surfaceMask = surface_create_validate(surfaceMask, surfaceSize, surfaceSize, false);
    surfaceSprite = surface_create_validate(surfaceSprite, surfaceSize, surfaceSize, false);
    surface_set_target(surfaceMask);
    draw_clear_alpha(c_black, 0);
    draw_sprite_ext(global.playerSpriteArray[array_length(global.playerSpriteArray) - 1], 0, surfaceOriginX, surfaceOriginY, surfaceScaleX, surfaceScaleY, 0, c_white, 1);
    __surface_reset_target();
    surface_set_target(surfaceSprite);
    draw_clear_alpha(c_black, 0);
    event_inherited();
    __surface_reset_target();
    gpu_set_blendmode_normal(101);
    shader_set(shd_player_mask);
    texture_set_stage(uMaskTexture, surface_get_texture(surfaceMask));
    shader_set_uniform_f(uMaskBody, 0);
    shader_set_uniform_f(uMaskHead, 0);
    shader_set_uniform_f(uMaskHand, 1);
    shader_set_uniform_f(uMaskWeapon, 1);
    draw_surface_ext(surfaceSprite, 0, 0, 1, 1, 0, c_white, 1);
    shader_reset();
    gpu_set_blendmode_normal(_blendmodeNormalPrevious);
}
else
{
    event_inherited();
}
