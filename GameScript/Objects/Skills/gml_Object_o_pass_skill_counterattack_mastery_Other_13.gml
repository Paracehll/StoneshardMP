event_inherited();

if (is_open && (is_enemy_skill || scr_is_weapon_type_any_hand("dagger")))
{
    with (owner)
        Weapon_Damage += 33;
}
