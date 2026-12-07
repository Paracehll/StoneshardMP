event_inherited();

if (instance_exists(o_player))
{
    var _maxLevel = scr_atr("LVL") == 30;
    var _currentXP = scr_atr("XP") - scr_atr("OldXP");
    var _maxXP = o_player.max_xp - scr_atr("OldXP");
    var _percentXP = _maxLevel ? 1 : (_currentXP / _maxXP);
    var _progressbarSprite = 6831;
    var _progressbarSpriteWidth = sprite_get_width(_progressbarSprite);
    var _progressbarSpriteHeight = sprite_get_height(_progressbarSprite);
    var _x = x + guiParent.adaptiveOffsetX;
    var _y = y + guiParent.adaptiveOffsetY;
    scr_drawCharCard(_x - 3, _y - 1, 6820, o_player.avatar, o_player.name, o_player.class, 88, 48, 2);
    scr_draw_text_doublecolor(_x + 2, _y + 53, ds_list_find_value(global.char_text, 7) + " ", scr_atr("LVL"), make_colour_rgb(149, 121, 106), 16777215, 0, 0, 0.5, global.f_digits);
    
    if (_percentXP > 0)
    {
        draw_sprite_part(_progressbarSprite, 1, 0, 0, min((_progressbarSpriteWidth * _percentXP) + 1, _progressbarSpriteWidth), _progressbarSpriteHeight, _x + 2, _y + 72);
        draw_sprite_part(_progressbarSprite, 0, 0, 0, min(_progressbarSpriteWidth * _percentXP, _progressbarSpriteWidth), _progressbarSpriteHeight, _x + 2, _y + 72);
    }
    
    if (!_maxLevel)
        scr_drawText(_x + (_progressbarSpriteWidth / 2) + 2, _y + 69, string(_currentXP) + "/" + string(_maxXP), 16777215, 1, 0, global.f_digits);
}
