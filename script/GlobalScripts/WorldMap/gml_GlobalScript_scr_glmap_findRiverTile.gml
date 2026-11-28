function scr_glmap_findRiverTile(arg0, arg1)
{
    var rawIndex = scr_glmap_getRawIndex(arg0, arg1, "Water", "River");
    var rnd = irandom(1);
    var imageIndex;
    
    switch (rawIndex)
    {
        case 6:
            if (scr_glmap_hasRoad(arg0, arg1))
                imageIndex = 14;
            else
                imageIndex = 0;
            
            break;
        
        case 9:
            if (scr_glmap_hasRoad(arg0, arg1))
                imageIndex = 15;
            else
                imageIndex = 1;
            
            break;
        
        case 12:
            imageIndex = 2;
            break;
        
        case 10:
            imageIndex = 3;
            break;
        
        case 5:
            imageIndex = 4;
            break;
        
        case 3:
            imageIndex = 5;
            break;
        
        case 8:
            if (bool(rnd))
                imageIndex = 6;
            else
                imageIndex = 10;
            
            break;
        
        case 2:
            if (bool(rnd))
                imageIndex = 7;
            else
                imageIndex = 11;
            
            break;
        
        case 4:
            if (bool(rnd))
                imageIndex = 8;
            else
                imageIndex = 12;
            
            break;
        
        case 1:
            if (bool(rnd))
                imageIndex = 9;
            else
                imageIndex = 13;
            
            break;
        
        default:
            imageIndex = -1;
            break;
    }
    
    return imageIndex;
}
