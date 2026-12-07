event_inherited();
__dsDebuggerMapClear(text_map);
ds_map_add(text_map, "Hand_Efficiency", 1 + global.open_weapon_one_hand_skills);
ds_map_add(text_map, "Ability_Cost", -(1 + global.open_weapon_one_hand_skills));
