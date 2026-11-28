event_inherited();

if (is_open && instance_exists(target))
{
    if (is_enemy_skill || scr_is_weapon_type_any_hand("dagger"))
    {
        if (attack_result != "miss" && !scr_instance_exists_in_list(5719, target.buffs))
        {
            scr_effect_create(5719, 1, target, target);
            scr_temp_effect_update(object_index, target, "Damage_Received", 33, 3);
        }
    }
}
