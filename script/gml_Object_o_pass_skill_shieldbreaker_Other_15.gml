event_inherited();

if (attack_result != "miss")
{
    if (is_enemy_skill || scr_is_weapon_type_any_hand("2haxe"))
    {
        with (target)
            scr_effect_update(1698, id, 6, 5);
    }
}
