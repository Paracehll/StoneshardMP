function scr_attack_counter_chance(arg0, arg1)
{
    var _isShootingWeapon = false;
    var _id = id;
    
    if (arg1 && scr_is_weapon_type_shooting())
        _isShootingWeapon = true;
    
    if (range < 2 && !_isShootingWeapon)
    {
        with (arg0)
        {
            if (!hasCTA || state == "flee" || counterattack_target == _id || (!is_player_enemy && is_player(other.id)))
                return false;
            
            if (variable_instance_exists(id, "owner") && instance_exists(owner))
            {
                if (owner.id == _id)
                    return false;
            }
            
            with (scr_instance_exists_in_list(6103))
            {
                if (!is_execute)
                {
                    is_execute = true;
                    return true;
                }
            }
            
            return scr_chance_value(CTA);
        }
    }
    
    return false;
}
