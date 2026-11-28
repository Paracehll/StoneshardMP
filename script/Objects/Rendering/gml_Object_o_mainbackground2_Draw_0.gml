event_inherited();
var _offsetX = sprite_width;

if (global.resolution == "2560x1080" || global.resolution == "2560x1440")
{
    draw_sprite(s_mainMenuBackPartMiddleBig, 0, x + _offsetX, y);
    _offsetX += sprite_get_width(s_mainMenuBackPartMiddleBig);
}
else
{
    draw_sprite(s_mainMenuBackPartMiddle, 0, x + _offsetX, y);
    _offsetX += sprite_get_width(s_mainMenuBackPartMiddle);
}

draw_sprite(s_mainMenuBackPartRight, 0, x + _offsetX, y);
