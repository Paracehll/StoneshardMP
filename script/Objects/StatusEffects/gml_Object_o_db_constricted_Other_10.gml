event_inherited();

if (!instance_exists(owner))
{
    instance_destroy();
    exit;
}

Blunt_Damage = 6 + (save_counter * 0.15 * 6);
Piercing_Damage = 3 + (save_counter * 0.15 * 3);
Unholy_Damage = 3 + (save_counter * 0.15 * 3);
save_counter++;
scr_damage_with_calc(target);
