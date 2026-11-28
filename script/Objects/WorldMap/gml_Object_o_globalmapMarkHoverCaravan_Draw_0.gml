event_inherited();

if (easingFillingPercent > 0)
{
    var _borderLeft = max(x - sprite_xoffset, guiVisibleAreaBorderLeft);
    var _borderTop = max((y - sprite_yoffset) + (sprite_height * (1 - easingFillingPercent)), guiVisibleAreaBorderTop);
    var _borderRight = min(_borderLeft + sprite_width, guiVisibleAreaBorderRight);
    var _borderBottom = min(_borderTop + sprite_height, guiVisibleAreaBorderBottom);
    scr_drawSpriteClipped(sprite_index, image_index + 1, x, y, _borderLeft, _borderTop, _borderRight, _borderBottom, image_xscale, image_yscale, image_blend, image_alpha);
}
