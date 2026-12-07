function scr_npc_choose_penalty(arg0)
{
    var _value = 0;
    
    if (arg0 == "days")
    {
        if (!object_is_ancestor(object_index, o_stupid_beast))
        {
            _value = 14;
        }
        else
        {
            switch (object_index)
            {
                case o_villagechicken:
                case o_villagechicken2:
                case o_duck01:
                case o_duck02:
                case o_cat_sleep:
                    _value = 1;
                    break;
                
                case o_npc_miller_dog:
                    _value = 2;
                    break;
                
                case o_villagepig01:
                case o_villagepig02:
                case o_villagepig03:
                    _value = 3;
                    break;
                
                case o_sheep_idle01:
                case o_sheep_idle02:
                    _value = 4;
                    break;
                
                case o_village_cow01:
                case o_village_cow02:
                    _value = 5;
                    break;
                
                default:
                    _value = 7;
                    break;
            }
        }
    }
    else if (arg0 == "penalty")
    {
        if (!object_is_ancestor(object_index, o_stupid_beast))
        {
            _value = 4000;
        }
        else
        {
            switch (object_index)
            {
                case o_villagechicken:
                case o_villagechicken2:
                case o_duck01:
                case o_duck02:
                case o_cat_sleep:
                    _value = 100;
                    break;
                
                case o_npc_miller_dog:
                    _value = 200;
                    break;
                
                case o_villagepig01:
                case o_villagepig02:
                case o_villagepig03:
                    _value = 400;
                    break;
                
                case o_sheep_idle01:
                case o_sheep_idle02:
                    _value = 600;
                    break;
                
                case o_village_cow01:
                case o_village_cow02:
                    _value = 1000;
                    break;
                
                default:
                    _value = 2000;
                    break;
            }
        }
    }
    else if (!object_is_ancestor(object_index, o_stupid_beast))
    {
        _value = -6000;
    }
    else
    {
        switch (object_index)
        {
            case o_villagechicken:
            case o_villagechicken2:
            case o_duck01:
            case o_duck02:
            case o_cat_sleep:
                _value = -100;
                break;
            
            case o_npc_miller_dog:
                _value = -200;
                break;
            
            case o_villagepig01:
            case o_villagepig02:
            case o_villagepig03:
                _value = -400;
                break;
            
            case o_sheep_idle01:
            case o_sheep_idle02:
                _value = -600;
                break;
            
            case o_village_cow01:
            case o_village_cow02:
                _value = -750;
                break;
            
            default:
                _value = -1000;
                break;
        }
    }
    
    return _value;
}
