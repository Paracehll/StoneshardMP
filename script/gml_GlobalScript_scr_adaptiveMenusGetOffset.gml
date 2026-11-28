function scr_adaptiveMenusGetOffset(arg0 = object_index)
{
    var _offsetX = 0;
    var _offsetY = 0;
    
    switch (arg0)
    {
        case 4748:
            switch (global.cameraHeight)
            {
                case 360:
                    _offsetX = 25;
                    _offsetY = 19;
                    break;
                
                case 384:
                    _offsetX = 37;
                    _offsetY = 29;
                    break;
                
                case 400:
                    _offsetX = 25;
                    _offsetY = 59;
                    break;
                
                case 450:
                    _offsetX = 37;
                    _offsetY = 93;
                    break;
                
                case 496:
                case 525:
                case 540:
                    _offsetX = 37;
                    _offsetY = 121;
                    break;
                
                case 600:
                    _offsetX = 37;
                    _offsetY = 184;
                    break;
                
                case 720:
                    _offsetX = 37;
                    _offsetY = 234;
                    break;
            }
            
            break;
        
        case 5790:
            switch (global.cameraHeight)
            {
                case 360:
                    _offsetX = 23;
                    _offsetY = 25;
                    break;
                
                case 384:
                    _offsetX = 35;
                    _offsetY = 34;
                    break;
                
                case 400:
                    _offsetX = 23;
                    _offsetY = 64;
                    break;
                
                case 450:
                    _offsetX = 35;
                    _offsetY = 98;
                    break;
                
                case 496:
                case 525:
                case 540:
                    _offsetX = 35;
                    _offsetY = 126;
                    break;
                
                case 600:
                    _offsetX = 35;
                    _offsetY = 189;
                    break;
                
                case 720:
                    _offsetX = 35;
                    _offsetY = 239;
                    break;
            }
            
            break;
        
        case 5864:
            switch (global.cameraHeight)
            {
                case 360:
                    _offsetX = 20;
                    _offsetY = 17;
                    break;
                
                case 384:
                    _offsetX = 29;
                    _offsetY = 27;
                    break;
                
                case 400:
                    _offsetX = 20;
                    _offsetY = 57;
                    break;
                
                case 450:
                    _offsetX = 29;
                    _offsetY = 91;
                    break;
                
                case 496:
                case 525:
                case 540:
                    _offsetX = 29;
                    _offsetY = 119;
                    break;
                
                case 600:
                    _offsetX = 29;
                    _offsetY = 182;
                    break;
                
                case 720:
                    _offsetX = 80;
                    _offsetY = 232;
                    break;
            }
            
            break;
        
        case 3953:
        case 2016:
            switch (global.cameraHeight)
            {
                case 360:
                    _offsetX = 25;
                    _offsetY = 24;
                    break;
                
                case 384:
                    _offsetX = 34;
                    _offsetY = 34;
                    break;
                
                case 400:
                    _offsetX = 25;
                    _offsetY = 64;
                    break;
                
                case 450:
                    _offsetX = 34;
                    _offsetY = 98;
                    break;
                
                case 496:
                case 525:
                case 540:
                    _offsetX = 34;
                    _offsetY = 126;
                    break;
                
                case 600:
                    _offsetX = 34;
                    _offsetY = 189;
                    break;
                
                case 720:
                    _offsetX = 85;
                    _offsetY = 239;
                    break;
            }
            
            break;
        
        case 4749:
            switch (global.cameraHeight)
            {
                case 360:
                    _offsetX = 20;
                    _offsetY = 17;
                    break;
                
                case 384:
                    _offsetX = 29;
                    _offsetY = 27;
                    break;
                
                case 400:
                    _offsetX = 20;
                    _offsetY = 57;
                    break;
                
                case 450:
                    _offsetX = 29;
                    _offsetY = 91;
                    break;
                
                case 496:
                case 525:
                case 540:
                    _offsetX = 29;
                    _offsetY = 119;
                    break;
                
                case 600:
                    _offsetX = 29;
                    _offsetY = 182;
                    break;
                
                case 720:
                    _offsetX = 80;
                    _offsetY = 232;
                    break;
            }
            
            break;
        
        case 2465:
        case 1970:
            switch (global.cameraHeight)
            {
                case 360:
                    _offsetX = 17;
                    _offsetY = 19;
                    _offsetX += ((arg0 == 2465) ? 3 : 0);
                    break;
                
                case 384:
                    _offsetX = 29;
                    _offsetY = 29;
                    break;
                
                case 400:
                    _offsetX = 17;
                    _offsetY = 59;
                    _offsetX += ((arg0 == 2465) ? 3 : 0);
                    break;
                
                case 450:
                    _offsetX = 29;
                    _offsetY = 93;
                    break;
                
                case 496:
                case 525:
                case 540:
                    _offsetX = 29;
                    _offsetY = 121;
                    break;
                
                case 600:
                    _offsetX = 29;
                    _offsetY = 184;
                    break;
                
                case 720:
                    _offsetX = (object_index == o_stash_inventory_left) ? 80 : 29;
                    _offsetY = 234;
                    break;
            }
            
            _offsetX += (object_index == o_stash_inventory_right);
            break;
        
        case 4739:
            switch (global.cameraHeight)
            {
                case 360:
                case 400:
                    _offsetX = 17;
                    _offsetY = 17;
                    break;
                
                default:
                    _offsetX = 24;
                    _offsetY = 24;
                    break;
            }
            
            break;
        
        case 5857:
            switch (global.cameraHeight)
            {
                case 360:
                case 400:
                    _offsetX = 27;
                    _offsetY = 27;
                    break;
                
                default:
                    _offsetX = 35;
                    _offsetY = 34;
                    break;
            }
            
            break;
        
        case 4741:
            switch (global.cameraHeight)
            {
                case 360:
                case 400:
                    _offsetX = 27;
                    _offsetY = 27;
                    break;
                
                default:
                    _offsetX = 35;
                    _offsetY = 34;
                    break;
            }
            
            break;
        
        case 6832:
            switch (global.cameraHeight)
            {
                case 360:
                case 400:
                    _offsetX = 27;
                    _offsetY = 27;
                    break;
                
                default:
                    _offsetX = 35;
                    _offsetY = 34;
                    break;
            }
            
            break;
        
        case 6741:
            switch (global.cameraHeight)
            {
                case 360:
                case 400:
                    _offsetX = 20;
                    _offsetY = 20;
                    break;
                
                default:
                    _offsetX = 27;
                    _offsetY = 27;
                    break;
            }
            
            break;
        
        case 6776:
            switch (global.cameraHeight)
            {
                case 360:
                case 400:
                    _offsetX = 27;
                    _offsetY = 27;
                    break;
                
                default:
                    _offsetX = 35;
                    _offsetY = 34;
                    break;
            }
            
            break;
        
        case 4762:
            switch (global.cameraHeight)
            {
                case 360:
                case 400:
                    _offsetX = 28;
                    _offsetY = 78;
                    break;
                
                default:
                    _offsetX = 33;
                    _offsetY = 82;
                    break;
            }
            
            break;
        
        case 9661:
            switch (global.cameraHeight)
            {
                case 360:
                case 400:
                    _offsetX = 20;
                    _offsetY = 20;
                    break;
                
                default:
                    _offsetX = 27;
                    _offsetY = 27;
                    break;
            }
            
            break;
        
        case 4756:
        case 4758:
        case 9682:
        case 4759:
        case 9689:
        case 2366:
        case 7298:
        case 6883:
        case 325:
        case 4761:
        case 9560:
            switch (global.cameraHeight)
            {
                case 360:
                case 400:
                    _offsetX = 29;
                    _offsetY = 29;
                    break;
                
                default:
                    _offsetX = 33;
                    _offsetY = 33;
                    break;
            }
            
            break;
        
        case 1203:
            switch (global.cameraHeight)
            {
                case 360:
                case 400:
                    _offsetX = 29;
                    _offsetY = 28;
                    break;
                
                default:
                    _offsetX = 33;
                    _offsetY = 32;
                    break;
            }
            
            break;
        
        case 2726:
        case 2501:
            switch (global.cameraHeight)
            {
                case 360:
                case 400:
                    _offsetX = 28;
                    _offsetY = 28;
                    break;
                
                default:
                    _offsetX = 33;
                    _offsetY = 32;
                    break;
            }
            
            break;
        
        case 2619:
            switch (global.cameraHeight)
            {
                case 360:
                case 400:
                    _offsetX = 29;
                    _offsetY = 28;
                    break;
                
                default:
                    _offsetX = 33;
                    _offsetY = 33;
                    break;
            }
            
            break;
        
        case 9616:
            switch (global.cameraHeight)
            {
                case 360:
                case 400:
                    _offsetX = 28;
                    _offsetY = 28;
                    break;
                
                default:
                    _offsetX = 33;
                    _offsetY = 33;
                    break;
            }
            
            break;
        
        case 2371:
        case 2182:
        case 2303:
            switch (global.cameraHeight)
            {
                case 360:
                case 400:
                    _offsetX = 27;
                    _offsetY = 27;
                    break;
                
                default:
                    _offsetX = 33;
                    _offsetY = 33;
                    break;
            }
            
            break;
    }
    
    return [_offsetX, _offsetY];
}
