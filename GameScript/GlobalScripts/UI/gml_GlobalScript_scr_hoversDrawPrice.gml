function scr_hoversDrawPrice(arg0, arg1, arg2, arg3, arg4, arg5 = 1, arg6 = 0.5)
{
    arg3 = string(arg3);
    var _priceWidth = scr_stringGetWidth(arg3, global.f_dmg, arg6) + (5 * arg6);
    var _priceHeight = scr_stringGetHeight(arg3, global.f_dmg, arg6);
    var _spriteWidth = sprite_get_width(arg2) * arg5;
    var _spriteHeight = sprite_get_height(arg2) * arg5;
    scr_drawText(arg0, arg1, arg3, arg4, 2, 0, global.f_dmg, arg6);
    draw_sprite_ext(arg2, 0, arg0 - _priceWidth - _spriteWidth, (arg1 + (_priceHeight / 2)) - (_spriteHeight / 2), arg5, arg5, 0, c_white, 1);
}
