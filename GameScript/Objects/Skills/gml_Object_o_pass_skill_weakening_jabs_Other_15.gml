if (damage > 0 && (is_enemy_skill || scr_is_weapon_type_any_hand("dagger")))
{
    with (target)
        scr_effect_update(1206, id, 6, 4);
}
