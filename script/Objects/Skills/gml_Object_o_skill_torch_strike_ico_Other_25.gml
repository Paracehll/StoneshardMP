event_inherited();

if (can_skill_use)
{
    var _can_skill_use = false;
    
    with (o_inv_torch)
    {
        if (equipped && ds_map_find_value(data, "is_fire") == true)
        {
            _can_skill_use = true;
            break;
        }
    }
    
    can_skill_use = _can_skill_use;
}
