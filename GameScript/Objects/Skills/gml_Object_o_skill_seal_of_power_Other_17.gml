if (instance_exists(owner))
{
    ds_map_replace(data, "Arcane_DMG_Default", owner.WIL * 0.1);
    ds_map_replace(data, "Fire_DMG", owner.WIL * 0.2);
    ds_map_replace(data, "Shock_DMG", owner.WIL * 0.2);
    ds_map_replace(data, "Arcane_DMG", owner.WIL * 0.2);
}

event_inherited();
