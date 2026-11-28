event_inherited();

if (instance_exists(target) && instance_exists(owner))
{
    if (owner.is_deal_damage && (is_enemy_skill || scr_is_weapon_type_any_hand("mace")))
    {
        if (scr_instance_exists_in_list(5920, target.buffs) || scr_instance_exists_in_list(5917, target.buffs) || scr_instance_exists_in_list(5918, target.buffs))
        {
            var _duration = 5 + (1 * !is_player(target));
            scr_temp_effect_update(object_index, target, "Hit_Chance", -5, _duration, 3);
            scr_temp_effect_update(object_index, target, "Weapon_Damage", -5, _duration, 3);
            scr_temp_effect_update(object_index, target, "FMB", 5, _duration, 3);
        }
    }
}
