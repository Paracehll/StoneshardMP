var dmg = ds_map_find_value_ext(data, "Poison_Damage_Self", 0);
Poison_Damage = dmg;
scr_damage_with_calc(target, true, 100, id, true);
scr_audio_play_at(2020);
event_inherited();
