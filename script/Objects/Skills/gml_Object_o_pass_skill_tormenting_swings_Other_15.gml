if (instance_exists(owner) && owner.is_deal_damage && is_open)
{
    if (is_enemy_skill || scr_is_weapon_type_any_hand("axe"))
    {
        with (target)
            scr_effect_update(1692, id, 5, 5);
    }
}
