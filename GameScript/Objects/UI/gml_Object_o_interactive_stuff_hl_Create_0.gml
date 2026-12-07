event_inherited();
depth = -y + 15;
image_speed = 0;
var ind = sprite_index;
scr_set_hl(ind);
sprite_index = s_empty;
mask_index = ind;
name = ds_list_find_value(global.inv_text, 8);
can_broke = false;
sound_open = -4;

scriptEvent = function()
{
};
