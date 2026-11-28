event_inherited();

if (is_open && (is_enemy_skill || scr_is_weapon_type_any_hand("spear")))
{
    if (scr_tile_distance_min(owner, target) == 1)
    {
        with (owner)
            Knockback_Chance += 30;
    }
}
