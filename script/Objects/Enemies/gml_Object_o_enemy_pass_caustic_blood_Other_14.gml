event_inherited();

if (instance_exists(attacker) && !attacker.shoot_attack && instance_exists(owner) && attack_result != "miss")
{
    if (scr_tile_distance_min(owner, attacker) == 1)
    {
        scr_damage_init();
        Caustic_Damage = 2 + (2 * scr_instance_in_list(6043, owner.buffs, 0)) + (2 * scr_instance_in_list(5965, owner.buffs, 0));
        Poison_Damage = 1;
        scr_damage_with_calc(attacker);
    }
}
