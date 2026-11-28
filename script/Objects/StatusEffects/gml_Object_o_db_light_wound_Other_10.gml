event_inherited();

if (instance_exists(target))
{
    if (ds_map_find_value(target.Body_Parts_map, Body_Part) > stability_value)
        scr_inst_change_buffs(stab_form_1);
}
