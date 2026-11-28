event_inherited();
skill = "Flaying";
scr_skill_atr(10);
target_group = 3794;
ignore_interact = true;
filter = scr_no_collision_filter;
info = ds_list_find_value(global.skill_info_text, 18);

check_condition = function(arg0)
{
    return scr_can_use_flaying(arg0);
};
