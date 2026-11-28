var _scale = 1 + (0.4 * (diss / dissStart));
shader_set(sh_whiteblend);
shader_set_uniform_f(uAlpha, diss);

with (owner)
{
    var _x = (x - sprite_xoffset) + (sprite_width / 2);
    var _y = (y - sprite_yoffset) + (sprite_height / 2);
    var _iconX = _x + ((sprite_get_xoffset(sprite_index) - (sprite_get_width(sprite_index) / 2)) * _scale);
    var _iconY = _y + ((sprite_get_yoffset(sprite_index) - (sprite_get_height(sprite_index) / 2)) * _scale);
    var _frameX = _x + ((sprite_get_xoffset(other.spriteFrame) - (sprite_get_width(other.spriteFrame) / 2)) * _scale);
    var _frameY = _y + ((sprite_get_yoffset(other.spriteFrame) - (sprite_get_height(other.spriteFrame) / 2)) * _scale);
    scr_drawSpriteClipped(other.spriteFrame, 0, _frameX, _frameY, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom, _scale, _scale);
    scr_drawSpriteClipped(sprite_index, 0, _iconX, _iconY, guiVisibleAreaBorderLeft, guiVisibleAreaBorderTop, guiVisibleAreaBorderRight, guiVisibleAreaBorderBottom, _scale, _scale);
}

shader_reset();
diss = max(0, diss - dissShift);
