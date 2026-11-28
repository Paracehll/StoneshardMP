function scr_dungeon_generate_name(arg0, arg1, arg2)
{
    var _name_list_preset = global.crypt_preset_name;
    var _location = __asset_get_index(scr_globaltile_get("room_type", arg1, arg2));
    var _name_index = 0;
    
    if (arg0 == "Bastion")
        _name_list_preset = global.bastion_preset_name;
    else if (arg0 == "Catacombs")
        _name_list_preset = global.dungeon_preset_name;
    else if (arg0 == "Cave")
        _name_list_preset = global.cave_preset_name;
    
    switch (_location)
    {
        case 475:
        case 497:
        case 181:
        case 648:
        case 782:
        case 783:
        case 676:
        case 690:
            _name_index = 1;
            break;
        
        case 500:
        case 182:
        case 178:
        case 781:
        case 691:
        case 692:
            _name_index = 2;
            break;
        
        case 495:
        case 498:
        case 239:
        case 240:
        case 785:
        case 786:
        case 693:
        case 697:
            _name_index = 3;
            break;
        
        case 174:
        case 183:
        case 179:
        case 698:
        case 699:
            _name_index = 4;
            break;
        
        case 469:
        case 496:
        case 241:
        case 242:
        case 243:
        case 784:
        case 700:
        case 701:
            _name_index = 5;
            break;
        
        case 180:
        case 238:
        case 175:
        case 284:
        case 702:
        case 703:
            _name_index = 6;
            break;
        
        case 633:
        case 634:
        case 704:
        case 705:
            _name_index = 7;
            break;
        
        case 706:
        case 707:
            _name_index = 8;
            break;
        
        case 716:
            _name_index = 9;
            break;
        
        case 717:
            _name_index = 10;
            break;
    }
    
    return ds_list_find_value_ext(_name_list_preset, _name_index, "N/A");
}
