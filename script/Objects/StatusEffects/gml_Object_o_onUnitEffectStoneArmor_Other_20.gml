var _blendmodeNormalPrevious = gpu_get_blendmode_normal();
var _spriteChangeHead = (sprite_index == spriteIndexStart && image_index >= 10) || sprite_index == spriteIndexLoop || (sprite_index == spriteIndexEnd && image_index <= 1);
var _spriteChangeBody = (sprite_index == spriteIndexStart && image_index >= 5) || sprite_index == spriteIndexLoop || (sprite_index == spriteIndexEnd && image_index <= 1);
surfaceCopy = surface_create_validate(surfaceCopy, surfaceSize, surfaceSize, false);
surfaceMask = surface_create_validate(surfaceMask, surfaceSize, surfaceSize, false);
surfaceSprite = surface_create_validate(surfaceSprite, surfaceSize, surfaceSize, false);
surface_set_target(surfaceCopy);
draw_clear_alpha(c_black, 0);
scr_drawSurfaceClipped(surface, 0, 0, 0, 0, surfaceSize, surfaceSize);
__surface_reset_target();
surface_set_target(surfaceMask);
draw_clear_alpha(c_black, 0);

if (ownerIsPlayer)
    draw_sprite_ext(global.playerSpriteArray[array_length(global.playerSpriteArray) - 1], 0, surfaceOriginX, surfaceOriginY, surfaceScaleX, surfaceScaleY, 0, c_white, 1);

__surface_reset_target();
surface_set_target(surfaceSprite);
draw_clear_alpha(c_black, 0);
event_inherited();

if (_spriteChangeBody)
{
    if (imageIndexGloveLeft != -1)
        draw_sprite_ext(spriteIndexGloveLeft, imageIndexGloveLeft, surfaceOriginX, surfaceOriginY, surfaceScaleX, surfaceScaleY, 0, c_white, 1);
    
    if (imageIndexGloveRight != -1)
        draw_sprite_ext(spriteIndexGloveRight, imageIndexGloveRight, surfaceOriginX, surfaceOriginY, surfaceScaleX, surfaceScaleY, 0, c_white, 1);
}

__surface_reset_target();
gpu_set_blendmode_normal(101);
shader_set(shd_player_mask);
texture_set_stage(uMaskTexture, surface_get_texture(surfaceMask));

if (_spriteChangeHead || _spriteChangeBody)
{
    shader_set_uniform_f(uMaskBody, 0);
    shader_set_uniform_f(uMaskHead, 0);
    shader_set_uniform_f(uMaskHand, 0);
    shader_set_uniform_f(uMaskWeapon, 0);
    
    if (_spriteChangeHead)
        shader_set_uniform_f(uMaskHead, 1);
    
    if (_spriteChangeBody)
    {
        shader_set_uniform_f(uMaskBody, 1);
        shader_set_uniform_f(uMaskHand, 1);
    }
    
    draw_clear_alpha(c_black, 0);
    draw_surface_ext(surfaceCopy, 0, 0, 1, 1, 0, c_white, 1);
}

shader_set_uniform_f(uMaskBody, 0);
shader_set_uniform_f(uMaskHead, 0);
shader_set_uniform_f(uMaskHand, 0);
shader_set_uniform_f(uMaskWeapon, 1);
draw_surface_ext(surfaceSprite, 0, 0, 1, 1, 0, c_white, 1);
shader_reset();
gpu_set_blendmode_normal(_blendmodeNormalPrevious);
