function scr_adaptiveTakeAllButtonCreate(arg0, arg1, arg2_, arg3_)
{
    if (global.getsomeActive)
    {
        var _spriteS = 17579;
        var arg2 = arg2_;
        var arg3 = arg3_;
        
        switch (global.resolution)
        {
            case "1280x720":
            case "1280x800":
                _spriteS = 17592;
                
                switch (arg0.object_index)
                {
                    case o_container:
                    case o_container_gold:
                    case o_container_quiver:
                    case o_container_sling_ammo:
                    case o_container_backpack:
                    case o_container_backpack_hunter:
                    case o_container_backpack_alchemist:
                    case o_container_backpack_small:
                    case o_container_backpack_treasure:
                    case o_container_backpack_medical:
                        arg2_ += 1;
                        arg3_ -= 13;
                        break;
                    
                    case o_container_casket:
                    case o_container_small_casket:
                    case o_container_church_casket:
                        arg2_ -= 1;
                        arg3_ -= 13;
                        break;
                    
                    case o_container_beltbag:
                    case o_container_backpack_trapper:
                    case o_container_backpack_burglar:
                        arg2_ -= 3;
                        arg3_ -= 13;
                        break;
                }
                
                break;
        }
        
        var _buttonS = scr_guiCreateInteractive(arg0, 9730, arg1, arg2, arg3 + 41);
        
        with (_buttonS)
        {
            scr_buttonSpriteDataUpdate(_spriteS);
            hoverPlacementsArray = [2, 1, 8, 0, 0, 1, -8, 0];
            owner = other.id;
        }
    }
    
    var _spriteIndex = 11465;
    
    switch (global.resolution)
    {
        case "1280x720":
        case "1280x800":
            _spriteIndex = 840;
            
            switch (arg0.object_index)
            {
                case o_container:
                case o_container_gold:
                case o_container_gold_BankPurse:
                case o_container_quiver:
                case o_container_sling_ammo:
                case o_container_backpack:
                case o_container_scrollcase:
                case o_container_backpack_hunter:
                case o_container_backpack_alchemist:
                case o_container_backpack_small:
                case o_container_backpack_treasure:
                case o_container_backpack_medical:
                    arg2_ += 1;
                    arg3_ -= 9;
                    break;
                
                case o_container_casket:
                case o_container_small_casket:
                case o_container_church_casket:
                    arg2_ -= 1;
                    arg3_ -= 9;
                    break;
                
                case o_container_beltbag:
                case o_container_backpack_trapper:
                case o_container_backpack_burglar:
                    arg2_ -= 3;
                    arg3_ -= 9;
                    break;
            }
            
            break;
    }
    
    var _button = scr_guiCreateInteractive(arg0, 4792, arg1, arg2_, arg3_);
    
    with (_button)
    {
        scr_buttonSpriteDataUpdate(_spriteIndex);
        hoverPlacementsArray = [2, 1, 8, 0, 0, 1, -8, 0];
    }
    
    return _button;
}
