function scr_slotSavesGetMax(arg0)
{
    var _savesMax = 0;
    
    switch (arg0)
    {
        case 0:
            _savesMax = 2;
            break;
        
        case 1:
            _savesMax = 3;
            break;
        
        case 2:
            _savesMax = 1;
            break;
    }
    
    return _savesMax;
}
