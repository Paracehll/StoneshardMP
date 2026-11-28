function scr_guiScreenInstanceX(arg0, arg1 = -4, arg2 = true)
{
    var _x = -15000;
    
    with (arg0)
    {
        _x = (arg2 && guiBaseParent == global.guiBaseContainerHidden) ? (x - -10000) : (x - -5000);
        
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
