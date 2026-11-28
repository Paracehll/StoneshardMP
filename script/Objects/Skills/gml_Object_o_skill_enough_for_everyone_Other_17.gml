event_inherited();
ds_map_replace(data, "CTA", 0.5 * owner.AGL);
ds_map_replace(data, "EVS", 0.5 * owner.PRC);
ds_map_replace(data, "Damage_Received", -0.5 * owner.Vitality);
