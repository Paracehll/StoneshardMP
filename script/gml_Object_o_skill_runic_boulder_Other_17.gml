if (instance_exists(owner))
{
    ds_map_replace(data, "Knockback_Chance", (75 * (owner.Magic_Power + owner.Geomantic_Power)) / 100);
    ds_map_replace(data, "HP", scr_runic_boulder_get_hp());
    ds_map_replace(data, "Arcane_Damage", (6 * (1 + (owner.Geomantic_Power / 100)) * owner.Magic_Power) / 100);
    ds_map_replace(data, "Arcane_Damage_Self", (6 * (1 + (owner.Geomantic_Power / 100)) * owner.Magic_Power) / 100);
    ds_map_replace(data, "MP_turn", -3);
}

event_inherited();
