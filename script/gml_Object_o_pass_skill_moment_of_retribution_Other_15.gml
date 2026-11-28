event_inherited();

if (global.contrattack && is_open && (is_enemy_skill || scr_is_weapon_type_any_hand("shield")))
{
    with (owner)
    {
        if (is_deal_damage)
            scr_block_restore(0.05);
    }
}
