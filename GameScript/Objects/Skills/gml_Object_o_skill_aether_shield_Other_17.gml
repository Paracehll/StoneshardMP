event_inherited();

if (instance_exists(owner))
{
    ds_map_replace(data, "Arcane_Damage", (0.1 * owner.WIL * (1 + (owner.Arcanistic_Power / 100)) * owner.Magic_Power) / 100);
    ds_map_replace(data, "Arcane_Damage_Knockback", 0.1);
    ds_map_replace(data, "Control_Res", 15 + (1.5 * owner.WIL));
    ds_map_replace(data, "Move_Res", 15 + (1.5 * owner.WIL));
    ds_map_replace(data, "Bleed_Res", 15 + (1.5 * owner.WIL));
    ds_map_replace(data, "Damage_Taken", -(10 + (0.5 * owner.WIL)));
}
