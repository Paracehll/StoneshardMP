if (interact_id != -4)
{
    if (!instance_exists(interact_id))
        instance_destroy();
    else if (interact_id.isQuest)
        scr_open_meachanism(interact_id);
}
else
{
    interact_id = collision_point(mouse_x, mouse_y, o_door_parent, 0, 0);
    
    if (interact_id < 0)
        interact_id = collision_point(mouse_x, mouse_y, o_villageDoorsEnter, 0, 0);
    
    if (interact_id < 0)
        interact_id = collision_point(mouse_x, mouse_y, c_container, 0, 0);
    
    if (interact_id < 0)
        interact_id = collision_point(mouse_x, mouse_y, c_abstract_chest, 0, 0);
    
    if (instance_exists(interact_id) && interact_id.isQuest)
        scr_open_meachanism(interact_id);
}
