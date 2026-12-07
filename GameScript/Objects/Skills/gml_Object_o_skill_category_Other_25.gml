with (o_skill_category)
{
    if (active)
    {
        for (var i = 0; i < array_length(skill); i++)
        {
            if (!is_string(skill[i]) && instance_exists(skill[i]))
            {
                with (skill[i])
                {
                    in_focus = false;
                    scr_guiInteractiveEventUpdate(id, -4);
                    guiVisibility = false;
                    scr_guiVisibleUpdate(id, false);
                }
            }
        }
        
        with (connectionsRender)
        {
            guiVisibility = false;
            scr_guiVisibleUpdate(id, false);
        }
        
        active = false;
        break;
    }
}

active = true;

for (var i = 0; i < array_length(skill); i++)
{
    if (!is_string(skill[i]))
    {
        with (skill[i])
        {
            in_focus = true;
            scr_guiInteractiveEventUpdate(id, 14);
            guiVisibility = true;
            scr_guiVisibleUpdate(id, true);
            event_user(7);
        }
    }
}

with (connectionsRender)
{
    guiVisibility = true;
    scr_guiVisibleUpdate(id, true);
}

with (o_skillmenu)
{
    branchSprite = other.branch_sprite;
    branchName = string_replace_all(ds_map_find_value(global.tier_name, other.text), "-\n", "");
}
