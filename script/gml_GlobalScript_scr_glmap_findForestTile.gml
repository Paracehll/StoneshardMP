function scr_glmap_findForestTile(arg0, arg1)
{
    var rawIndex = scr_glmap_getRawIndex(arg0, arg1, "Biome", "Pine", true);
    var imageIndex;
    
    switch (rawIndex)
    {
        case 64:
        case 192:
        case 96:
        case 224:
            imageIndex = 4;
            break;
        
        case 2:
        case 3:
        case 6:
        case 7:
            imageIndex = 3;
            break;
        
        case 8:
        case 9:
        case 40:
        case 41:
            imageIndex = 1;
            break;
        
        case 16:
        case 20:
        case 148:
        case 149:
            imageIndex = 2;
            break;
        
        case 11:
        case 15:
        case 43:
        case 47:
            imageIndex = 9;
            break;
        
        case 22:
        case 23:
        case 55:
        case 150:
        case 151:
            imageIndex = 10;
            break;
        
        case 104:
        case 105:
        case 232:
        case 233:
            imageIndex = 11;
            break;
        
        case 208:
        case 212:
        case 244:
            imageIndex = 12;
            break;
        
        case 144:
        case 176:
        case 180:
            imageIndex = 13;
            break;
        
        case 1:
            imageIndex = 6;
            break;
        
        case 4:
            imageIndex = 5;
            break;
        
        case 128:
            imageIndex = 7;
            break;
        
        case 32:
            imageIndex = 8;
            break;
        
        default:
            imageIndex = 0;
            break;
    }
    
    return imageIndex;
}
