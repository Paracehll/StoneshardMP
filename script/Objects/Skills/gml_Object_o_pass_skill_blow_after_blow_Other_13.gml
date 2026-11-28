event_inherited();

if (is_open && (is_enemy_skill || scr_is_weapon_type_any_hand("2hmace")))
{
    if (!is_enemy_skill && o_player.attack_type == "noWeapon")
        exit;
    
    if (!is_execute)
    {
        var _swing = scr_instance_exists_in_list(6084, owner.buffs);
        
        if (!_swing)
        {
            scr_effect_create(6084, 1 + add_duration, owner, owner);
        }
        else
        {
            with (_swing)
            {
                if (duration < 2)
                    duration = 1 + other.add_duration;
            }
        }
        
        scr_temp_effect_update(object_index, owner, "MP_Restoration", 15, 4, 2);
    }
    
    add_duration = 0;
    is_execute = true;
}
