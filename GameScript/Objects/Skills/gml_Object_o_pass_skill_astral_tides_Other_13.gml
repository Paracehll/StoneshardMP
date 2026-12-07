event_inherited();

if (damage)
{
    with (target)
    {
        scr_temp_effect_update(other.object_index, id, "Magic_Resistance", -10, 3, 2);
        scr_temp_effect_update(other.object_index, id, "Arcane_Resistance", -10, 3, 2);
    }
}
else
{
    scr_damage_init();
    Arcane_Damage = 5 * (1 + (owner.Arcanistic_Power / 100));
    scr_damage_with_calc(target, true, 0, id, true);
}
