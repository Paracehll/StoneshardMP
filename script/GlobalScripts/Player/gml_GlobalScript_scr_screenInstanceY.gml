function scr_screenInstanceY(arg0, arg1 = -4)
{
    var _y = -100000;
    
    with (arg0)
    {
        _y = y - global.cameraY;
        
        switch (arg1)
        {
            case 0:
                _y -= sprite_yoffset;
                break;
            
            case 2:
                _y += (sprite_height - sprite_yoffset);
                break;
            
            case 1:
                _y += ((sprite_height / 2) - sprite_yoffset);
                break;
        }
    }
    
    return _y;
}
