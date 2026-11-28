function scr_glmap_findRoadTile(arg0, arg1)
{
    var rawIndex = scr_glmap_getRawIndex(arg0, arg1, "Road", "None");
    var imageIndex;
    
    switch (rawIndex)
    {
        case 1:
            imageIndex = 14;
            break;
        
        case 2:
            imageIndex = 13;
            break;
        
        case 4:
            imageIndex = 12;
            break;
        
        case 8:
            imageIndex = 11;
            break;
        
        case 9:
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
        
        case 14:
            imageIndex = 6;
            break;
        
        case 11:
            imageIndex = 7;
            break;
        
        case 13:
            imageIndex = 8;
            break;
        
        case 7:
            imageIndex = 9;
            break;
        
        case 15:
            imageIndex = 10;
            break;
        
        default:
            imageIndex = 0;
            break;
    }
    
    return imageIndex;
}
