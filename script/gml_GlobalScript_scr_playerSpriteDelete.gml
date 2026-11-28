function scr_playerSpriteDelete()
{
    for (var _i = 0; _i <= 4; _i++)
    {
        var _sprite = global.playerSpriteArray[_i];
        
        if (_sprite != -4)
        {
            if (sprite_exists(_sprite))
            {
                sprite_flush(_sprite);
                sprite_delete(_sprite);
                __show_debug_message("[PLAYER SPRITE] Flush and delete sprite with id " + string(global.playerSpriteArray[_i]));
            }
            
            global.playerSpriteArray[_i] = -4;
        }
    }
    
    global.playerSpriteSpeed = 0;
    global.playerSpriteIndex = 0;
}
