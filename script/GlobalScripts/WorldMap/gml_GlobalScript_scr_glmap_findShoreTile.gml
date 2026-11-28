function scr_glmap_findShoreTile(arg0, arg1)
{
    var rawIndex = scr_glmap_getRawIndex(arg0, arg1, "Water", "Sea", true);
    var index = 0;
    
    switch (rawIndex)
    {
        case 11:
        case 10:
            index = 1;
            break;
        
        case 22:
        case 18:
        case 150:
            index = 2;
            break;
        
        case 31:
        case 29:
        case 28:
            index = 3;
            break;
        
        case 72:
        case 104:
        case 64:
        case 233:
        case 105:
        case 232:
            index = 4;
            break;
        
        case 66:
        case 74:
        case 75:
        case 107:
        case 235:
            index = 5;
            break;
        
        case 126:
            index = 6;
            break;
        
        case 127:
            index = 7;
            break;
        
        case 208:
        case 80:
        case 212:
            index = 8;
            break;
        
        case 219:
            index = 9;
            break;
        
        case 214:
        case 198:
        case 194:
        case 246:
        case 215:
            index = 10;
            break;
        
        case 223:
        case 217:
        case 201:
            index = 11;
            break;
        
        case 248:
        case 249:
        case 253:
        case 184:
        case 152:
        case 88:
        case 120:
        case 240:
            index = 12;
            break;
        
        case 251:
            index = 13;
            break;
        
        case 254:
            index = 14;
            break;
        
        case 255:
            index = 15;
            break;
        
        default:
            index = -1;
            break;
    }
    
    return index;
}
