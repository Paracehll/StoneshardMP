if (interact_id != -4)
{
    if (!instance_exists(interact_id))
        instance_destroy();
    else
        scr_open_meachanism(interact_id);
}
else
{
    interact_id = collision_point(mouse_x, mouse_y, o_door_parent, 0, 0);
    
    if (interact_id >= 0)
    {
        if (object_index != o_skill_use_tinker && object_is_ancestor(interact_id.object_index, o_cryptdoor_parent))
            interact_id = -4;
    }
    else
    {
        interact_id = collision_point(mouse_x, mouse_y, o_villageDoorsEnter, 0, 0);
        
        if (interact_id < 0)
            interact_id = collision_point(mouse_x, mouse_y, c_abstract_chest, 0, 0);
        
        if (interact_id < 0)
            interact_id = collision_point(mouse_x, mouse_y, c_container, 0, 0);
        
        if (interact_id < 0 && object_index == o_skill_use_tinker)
        {
            interact_id = collision_point(mouse_x, mouse_y, o_trap, 0, 0);
            
            with (interact_id)
            {
                if (is_disarm)
                    other.interact_id = -4;
            }
        }
    }
    
    scr_open_meachanism(interact_id);
}
