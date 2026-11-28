if (instance_exists(owner))
{
    ds_map_replace(data, "Blunt_Damage", scr_stone_spikes_get_dmg());
    ds_map_replace(data, "Piercing_Damage", 14 * ((owner.Magic_Power + owner.Geomantic_Power) / 100));
    ds_map_replace(data, "Knockback_Chance", (40 * (owner.Magic_Power + owner.Geomantic_Power)) / 100);
    ds_map_replace(data, "Stun_Chance", (10 * (owner.Magic_Power + owner.Geomantic_Power)) / 100);
    ds_map_replace(data, "HP", scr_stone_spikes_get_hp());
}

event_inherited();
