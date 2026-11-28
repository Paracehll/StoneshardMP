function scr_playerSpriteArrayDrawMask(arg0, arg1, arg2, arg3)
{
    var _uMaskTextureDst = shader_get_sampler_index(shd_player_part_mask, "uMaskTextureDst");
    var _maskTextureDst = surface_get_texture(arg2);
    shader_set(shd_player_part_mask);
    texture_set_stage(_uMaskTextureDst, _maskTextureDst);
    draw_surface(arg3, arg0, arg1);
    shader_reset();
}
