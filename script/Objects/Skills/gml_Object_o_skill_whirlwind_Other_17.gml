event_inherited();
ds_map_replace(data, "Stagger_Chance", math_round(80 + (2 * owner.STR)));
ds_map_replace(data, "CTA", -math_round(2 * (owner.AGL + owner.PRC)));
ds_map_replace(data, "Move_Chance", math_round(100 + (3 * owner.AGL)));
