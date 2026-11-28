function scr_adaptiveMenusTitleGetOffset(arg0 = object_index)
{
    var _offsetX = 0;
    var _offsetY = 13;
    
    switch (global.resolution)
    {
        case "1280x720":
        case "1280x800":
            _offsetY -= 4;
            break;
        
        case "2560x1440":
            switch (arg0)
            {
                case 4748:
                case 5790:
                case 1970:
                    _offsetX -= 26;
                    _offsetY += 50;
                    break;
                
                case 5864:
                case 4749:
                case 2465:
                case 3953:
                case 2016:
                    _offsetX += 26;
                    _offsetY += 50;
                    break;
            }
            
            break;
    }
    
    return [_offsetX, _offsetY];
}
