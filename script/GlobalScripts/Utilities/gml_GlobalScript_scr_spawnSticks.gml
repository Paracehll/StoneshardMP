function scr_spawnSticks(arg0)
{
    if (arg0 != -4)
    {
        var _sticksSprite = object_get_sprite(arg0);
        var _sticksSpriteWidth = sprite_get_width(_sticksSprite);
        var _sticksSpriteHeight = sprite_get_height(_sticksSprite);
        var _sticksSpriteOffsetX = sprite_get_xoffset(_sticksSprite);
        var _sticksSpriteOffsetY = sprite_get_yoffset(_sticksSprite);
        
        repeat (choose(0, irandom(1)))
        {
            var _x = x + _sticksSpriteOffsetX;
            var _y = y + _sticksSpriteOffsetY;
            var _offsetX = choose(-_sticksSpriteWidth, 0, 26);
            var _offsetY = choose(-_sticksSpriteHeight, 0, 26);
            
            if (_offsetX != 0 || _offsetY != 0)
                instance_create_depth(_x + _offsetX, _y + _offsetY, 0, arg0);
        }
    }
}
