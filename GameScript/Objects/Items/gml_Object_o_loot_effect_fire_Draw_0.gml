if (sprite_index == -1)
    exit;

if (solidSprite == -4)
{
    var _spriteWidth = sprite_get_width(sprite_index);
    var _spriteHeight = sprite_get_height(sprite_index);
    var _spriteOffsetX = sprite_get_xoffset(sprite_index);
    var _spriteOffsetY = sprite_get_yoffset(sprite_index);
    var _surface = surface_create(_spriteWidth, _spriteHeight);
    surface_set_target(_surface);
    draw_clear_alpha(c_black, 0);
    scr_drawSpriteSolid(sprite_index, image_index, _spriteOffsetX, _spriteOffsetY, 1, 1, 0, 16777215, 1, 1);
    __surface_reset_target();
    solidSprite = sprite_create_from_surface(_surface, 0, 0, _spriteWidth, _spriteHeight, false, false, _spriteOffsetX, _spriteOffsetY);
    surface_free(_surface);
}

var _thresholdColor = floor(255 * (1 - threshold));
var _thresholdSolid = max(0, threshold - 0.02);
scr_drawSpriteTransition(solidSprite, 0, x, y, image_xscale, image_yscale, image_angle, make_color_rgb(246, 187, 21), image_alpha, _thresholdSolid, noiseOffset);
scr_drawSpriteTransition(sprite_index, image_index, x, y, image_xscale, image_yscale, image_angle, make_color_rgb(_thresholdColor, _thresholdColor, _thresholdColor), image_alpha, threshold, noiseOffset);
