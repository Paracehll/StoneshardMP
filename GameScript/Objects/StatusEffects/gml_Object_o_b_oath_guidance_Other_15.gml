event_inherited();
stage = min(stage, 6);
atr = min(atr, 6);
param = min(param, 6);
save_counter = min(save_counter, 6);
ds_map_replace(data, "Hit_Chance", stage * 6);
ds_map_replace(data, "FMB", -atr * 6);
ds_map_replace(data, "EVS", param * 6);
ds_map_replace(data, "Damage_Received", save_counter * -6);
