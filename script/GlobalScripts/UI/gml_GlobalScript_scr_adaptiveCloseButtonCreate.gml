function scr_adaptiveCloseButtonCreate(arg0, arg1, arg2, arg3)
{
    var _parentObjectIndex = arg0.object_index;
    var _spriteIndex = 7087;
    
    switch (global.resolution)
    {
        case "1280x720":
        case "1280x800":
            _spriteIndex = 11387;
            
            switch (_parentObjectIndex)
            {
                case 5864:
                case 4749:
                case 2465:
                case 3953:
                case 2016:
                    arg2 -= 12;
                    arg3 -= 2;
                    break;
                
                case 4748:
                case 5790:
                case 1970:
                    arg2 -= 14;
                    arg3 -= 2;
                    break;
                
                case 4741:
                case 6776:
                case 6832:
                    arg2 -= 7;
                    arg3 -= 2;
                    break;
                
                case 6741:
                case 4739:
                    arg2 -= 5;
                    arg3 -= 2;
                    break;
                
                case 4756:
                case 4758:
                case 9682:
                case 4761:
                case 1203:
                case 4759:
                case 9689:
                case 7298:
                case 2366:
                case 2619:
                case 6883:
                case 325:
                case 9560:
                    arg2 += 1;
                    arg3 -= 2;
                    break;
                
                case 2726:
                case 2501:
                case 9616:
                    arg2 -= 1;
                    arg3 -= 2;
                    break;
                
                case 2371:
                case 2182:
                case 2303:
                    arg2 -= 3;
                    arg3 -= 2;
                    break;
            }
            
            break;
        
        case "2560x1440":
            switch (_parentObjectIndex)
            {
                case 4748:
                case 5790:
                case 1970:
                    arg3 += 50;
                    break;
                
                case 5864:
                case 4749:
                case 2465:
                case 3953:
                case 2016:
                    arg2 += 51;
                    arg3 += 50;
                    break;
            }
            
            break;
    }
    
    var _button = scr_guiCreateInteractive(arg0, 6846, arg1, arg2, arg3);
    
    with (_button)
    {
        scr_buttonSpriteDataUpdate(_spriteIndex);
        hoverPlacementsArray = [1, 0, 0, -8, 1, 2, 0, 8];
    }
    
    return _button;
}
