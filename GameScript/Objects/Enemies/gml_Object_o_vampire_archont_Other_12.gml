if (skill != "")
{
    target = 5376;
    
    if (instance_exists(target))
    {
        var _skill_name = scr_actionsLogGetNameSkill(-4, ds_map_find_value_ext(global.skill_name_text, skill, skill));
        
        if (scr_actionsLogVisible(target) && scr_get_value_Dmap(skill, "Target") == "Target Object")
            scr_actionsLog("castSpellTarget", [scr_actionsLogGetName(id), _skill_name, scr_actionsLogGetName(target)]);
        else
            scr_actionsLog("castSpell", [scr_actionsLogGetName(id), _skill_name]);
    }
}
