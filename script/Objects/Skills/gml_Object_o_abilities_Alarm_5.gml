image_index = 0;

if (global.inv_select || instance_exists(o_gui_no_click))
{
    image_index = 1;
    is_ready = false;
}

if (image_index == 0)
{
    if (instance_exists(o_db_crowbar))
    {
        image_index = 1;
    }
    else if (instance_exists(owner_skill) && owner_skill != -1)
    {
        if (!owner_skill.can_skill_use)
            image_index = 1;
    }
}

alarm[5] = 1;
