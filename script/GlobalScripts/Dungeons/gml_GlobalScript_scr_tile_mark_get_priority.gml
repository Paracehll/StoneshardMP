function scr_tile_mark_get_priority(arg0, arg1)
{
    var _tile = scr_tile_mark_get_instance(arg0, arg1);
    
    if (_tile > 0)
    {
        if (instance_exists(_tile))
        {
            if (object_is_ancestor(_tile.object_index, o_trap))
            {
                var _index = ds_list_find_index(trap_found_list, _tile);
                
                if (_tile.is_disarm || _index < 0 || (_index > 0 && canDisarm))
                    return 0;
            }
            
            switch (_tile.object_index)
            {
                case o_bear_trap:
                    return priorityTrapBear;
                    break;
                
                case o_p_fire:
                case o_acidpool:
                    return priorityAreaFire;
                    break;
                
                case o_inferno_tile:
                    return priorityAreaInferno;
                    break;
                
                case o_lava_tile:
                    return priorityAreaMagma;
                    break;
                
                case o_earth_quake_tile:
                    return priorityEarthQuake;
                    break;
                
                case o_bonelake:
                    return 0;
                    break;
                
                case o_vampire_rune:
                    return 0;
                    break;
                
                case o_p_fire_burning_offering:
                    return priorityBurningOffering;
                    break;
                
                default:
                    return -25;
            }
        }
    }
    
    return 0;
}
