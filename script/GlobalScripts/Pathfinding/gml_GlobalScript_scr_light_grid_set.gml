function scr_light_grid_set(arg0, arg1, arg2 = 3)
{
    light_x = arg0;
    light_y = arg1;
    
    if (!variable_instance_exists(id, "light_radius"))
        light_radius = arg2;
    
    light_from_grid = true;
    light_is_active = true;
    
    if (!variable_instance_exists(id, "light_pyrophobia_force"))
        light_pyrophobia_force = false;
    
    if (!variable_instance_exists(id, "light_parent_instance"))
        light_parent_instance = -4;
    
    is_spotlight = object_is(object_index, 5290);
    is_spotlight_radius_calc = false;
    is_light_can_viewed = false;
    is_light_to_remove_from_array = false;
    scr_light_grid_register_instance(id);
}
