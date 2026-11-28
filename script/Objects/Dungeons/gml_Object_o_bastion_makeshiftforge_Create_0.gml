event_inherited();
scr_material_wood();
corpse_type = 2515;
image_speed = 0;
image_index = 0;
highsign = -4;

customDestroy = function()
{
};

name = ds_list_find_value(global.inv_text, 77);
death_sound = 379;
ds_map_add(data, "is_quest_item", true);
HP = 150;
max_hp = HP;
__dsDebuggerListClear(impact_sound);
ds_list_add(impact_sound, 648, 2539, 274, 256);
death_sound = 2310;
emo_death_sound = choose(2191, 346, 2463, 2176);
