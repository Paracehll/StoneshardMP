event_inherited();

if (is_open && instance_exists(owner) && attack_result != "miss")
{
    if (scr_is_weapon_type_any_hand("sword") || is_enemy_skill)
        scr_effect_update(3993, owner, 5, 5);
}
