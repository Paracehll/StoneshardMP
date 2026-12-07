event_inherited();
var _borderLeft = 0;
var _borderTop = max(headerHeight, tierHeight);
var _borderRight = width - tierWidth;
var _borderBottom = height - max(headerHeight, tierHeight);
var _overflowOffsetX = scr_guiPositionNormalize((-overflowWidthOffset * surfaceScale) + _borderLeft, guiPositionPrecision * surfaceScale);
var _overflowOffsetY = scr_guiPositionNormalize((-overflowHeightOffset * surfaceScale) + _borderTop, guiPositionPrecision * surfaceScale);
scr_drawBG(_borderLeft, _borderTop, _borderRight, _borderBottom, make_color_rgb(27, 25, 38), 1);

with (contentRender)
{
    event_user(3);
    
    if (surfaceExists)
        scr_drawSurfaceClipped(surface, _overflowOffsetX, _overflowOffsetY, _borderLeft, _borderTop, _borderLeft + _borderRight, _borderTop + _borderBottom);
}

scr_hoversDrawBoard(_borderLeft, _borderTop, _borderRight, _borderBottom, surfaceScale, false);

if (tierDraw)
{
    var _tierX = (width - tierWidth - (sprite_get_width(s_hoverTierBG) * surfaceScale)) + (2 * surfaceScale);
    var _tierY = _borderTop - (1 * surfaceScale);
    draw_sprite_ext(s_hoverTierBG, 0, _tierX, _tierY, surfaceScale, surfaceScale, 0, c_white, 1);
    draw_sprite_ext(tierSpriteIndex, tierIndex, _tierX + (6 * surfaceScale), _tierY, surfaceScale, surfaceScale, 0, c_white, 1);
}

if (headerDraw)
{
    var _headerX = (width - tierWidth) / 2;
    var _headerY = 0;
    draw_sprite_ext(s_hoverHeader, 0, _headerX - (headerWidth / 2), _headerY, surfaceScale, surfaceScale, 0, c_white, 1);
    scr_drawText(_headerX, _headerY + headerHeight, headerText, make_colour_rgb(149, 121, 106), 1, 1, global.f_digits, textScale, 1);
}
