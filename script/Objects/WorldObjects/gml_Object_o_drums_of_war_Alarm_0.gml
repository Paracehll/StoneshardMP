scr_noise_source_produce(20, owner);
var _size = array_length(target_array);

for (var i = 0; i < _size; i++)
{
    with (target_array[i])
    {
        scr_morale_add((irandom_range(10, 20) * morale_max) / 100);
        scr_temp_incr_atr("Skills_Energy_Cost", -50, 4, id, id);
        scr_temp_incr_atr("MP_Restoration", 25, 4, id, id);
        scr_skill_category_change_KD_enemy(id, -4, "Charge");
        scr_skill_category_change_KD_enemy(id, -4, "Maneuver");
    }
}

event_inherited();
