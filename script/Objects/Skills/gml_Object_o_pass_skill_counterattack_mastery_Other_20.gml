event_inherited();

if (is_open && (is_enemy_skill || scr_is_weapon_type_any_hand("dagger")))
{
    with (owner)
        scr_effect_update(9593, id, 6, 4);
}
