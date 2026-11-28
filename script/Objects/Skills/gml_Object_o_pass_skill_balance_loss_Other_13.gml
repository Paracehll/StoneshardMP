event_inherited();

if (is_open && (is_enemy_skill || scr_is_weapon_type_any_hand("2hmace")))
{
    with (target)
    {
        var _duration = 3 + (1 * !is_player());
        scr_temp_effect_update(other.object_index, id, "Stun_Resistance", -5, _duration, 3);
        scr_temp_effect_update(other.object_index, id, "FMB", 5, _duration, 3);
        scr_temp_effect_update(other.object_index, id, "EVS", -10, _duration, 3);
    }
}
