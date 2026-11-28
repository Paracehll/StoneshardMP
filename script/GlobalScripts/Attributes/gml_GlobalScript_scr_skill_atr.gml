function scr_skill_atr()
{
    var _id_name = argument[0];
    
    if (!object_is_ancestor(object_index, o_skill_passive))
    {
        scr_create_skill_map(skill);
        maxKD = scr_get_value_Dmap(skill, "max_KD");
        MPcost = scr_get_value_Dmap(skill, "MP");
        pointed = scr_get_value_Dmap(skill, "Target");
        base_range = scr_get_value_Dmap(skill, "Range");
        range = base_range;
        spell = scr_get_value_Dmap(skill, "idName");
        duration = scr_get_value_Dmap(skill, "duration");
        cast_time = scr_get_value_Dmap(skill, "Cast");
        AOE_Len = scr_get_value_Dmap(skill, "AOE_Len");
        AOE_Width = scr_get_value_Dmap(skill, "AOE_Width");
        is_moving = scr_get_value_Dmap(skill, "is_moving_zone");
        class = scr_get_value_Dmap(skill, "Class");
        can_scale_range = scr_get_value_Dmap(skill, "Bonus_Range");
        is_movement = scr_get_value_Dmap(skill, "is_movement");
        is_knockback = scr_get_value_Dmap(skill, "is_knockback");
        is_crime = scr_get_value_Dmap(skill, "is_crime");
        metacategory = scr_get_value_Dmap(skill, "Metacategory");
        name = ds_map_find_value_ext(global.skill_name_text, skill, skill);
        desc = ds_map_find_value_ext(global.skill_desc, skill, skill);
        branch = scr_get_value_Dmap(skill, "Branch");
        FMB = scr_get_value_Dmap(skill, "FMB");
        Armor_Piercing = 0;
        bArmor_Piercing = scr_get_value_Dmap(skill, "AP");
        Tags = scr_get_value_Dmap(skill, "Tags");
    }
    else
    {
        name = ds_map_find_value_ext(global.skill_name_text, _id_name, _id_name);
        desc = ds_map_find_value_ext(global.skill_desc, _id_name, _id_name);
    }
    
    if (!object_is_ancestor(object_index, o_skill_passive))
    {
        if (pointed == "No Target")
            ds_list_add(mid_text, ds_list_find_value(global.skill_mid_text, 1), ds_list_find_value(global.skill_type, 4), 16777215);
        else if (pointed == "Target Object" || pointed == "Target Ally")
            ds_list_add(mid_text, ds_list_find_value(global.skill_mid_text, 1), ds_list_find_value(global.skill_type, 1), 16777215);
        else if (pointed == "Target Point")
            ds_list_add(mid_text, ds_list_find_value(global.skill_mid_text, 1), ds_list_find_value(global.skill_type, 2), 16777215);
        else
            ds_list_add(mid_text, ds_list_find_value(global.skill_mid_text, 1), ds_list_find_value(global.skill_type, 3), 16777215);
        
        if (range > 0)
            ds_list_add(mid_text, ds_list_find_value(global.skill_mid_text, 4), "range", 16777215);
    }
}
