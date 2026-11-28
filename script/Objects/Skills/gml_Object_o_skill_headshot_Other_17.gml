if (instance_exists(owner))
{
    ds_map_replace(data, "Bodypart_Damage", 20 + owner.PRC + owner.AGL);
    ds_map_replace(data, "CRT", (0.5 * owner.AGL) + (0.5 * owner.STR));
    ds_map_replace(data, "CRTD", 2 * owner.PRC);
    ds_map_replace(data, "Regen_MP", 2 * owner.WIL);
}

event_inherited();
