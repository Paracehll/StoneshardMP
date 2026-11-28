function scr_guiScreenInstanceY(arg0, arg1 = -4, arg2 = true)
{
    var _y = -15000;
    
    with (arg0)
    {
        _y = (arg2 && guiBaseParent == global.guiBaseContainerHidden) ? (y - -10000) : (y - -5000);
        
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
