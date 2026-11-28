function scr_screenInstanceX(arg0, arg1 = -4)
{
    var _x = -100000;
    
    with (arg0)
    {
        _x = x - global.cameraX;
        
        switch (arg1)
        {
            case 0:
                _x -= sprite_xoffset;
                break;
            
            case 2:
                _x += (sprite_width - sprite_xoffset);
                break;
            
            case 1:
                _x += ((sprite_width / 2) - sprite_xoffset);
                break;
        }
    }
    
    return _x;
}
