event_inherited();

if (is_open && scr_is_weapon_type_any_hand("dagger"))
{
    scr_temp_effect_update(object_index, o_player.id, "CTA", 15, duration, 1);
    scr_temp_effect_update(object_index, o_player.id, "CRT", 5, duration, 1);
}
