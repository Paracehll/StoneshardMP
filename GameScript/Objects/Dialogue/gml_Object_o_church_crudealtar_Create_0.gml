event_inherited();
scr_material_wood();
corpse_type = 2515;
image_speed = 0;
image_index = 0;

customDestroy = function()
{
};

name = ds_list_find_value(global.inv_text, 34);
death_sound = 379;
ds_map_add(data, "is_quest_item", true);
HP = 150;
max_hp = HP;
name = ds_list_find_value(global.inv_text, 34);
