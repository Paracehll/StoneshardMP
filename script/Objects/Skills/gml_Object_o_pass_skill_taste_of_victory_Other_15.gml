event_inherited();

if (is_open && instance_exists(owner) && (is_enemy_skill || scr_is_weapon_type_any_hand("2hsword")))
{
    if (!instance_exists(target) || (object_is_ancestor(target.object_index, o_unit) && (target.HP - damage) < 1))
    {
        var _is_player = is_player(owner);
        
        with (scr_instance_exists_in_list(6082, owner.buffs))
            scr_modifer_duration_change(1, !_is_player);
        
        with (scr_instance_exists_in_list(6074, owner.buffs))
            scr_modifer_duration_change(1, !_is_player);
    }
    
    if (attack_result != "miss")
    {
        with (target)
        {
            if (scr_instance_exists_in_list(5917))
            {
                scr_temp_effect_update(other.object_index, other.owner, "Bodypart_Damage", 10, 5, 3);
                scr_temp_effect_update(other.object_index, other.owner, "Bleeding_Chance", 10, 5, 3);
            }
        }
    }
}
