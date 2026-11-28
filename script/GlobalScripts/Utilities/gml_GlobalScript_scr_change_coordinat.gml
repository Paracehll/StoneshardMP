function scr_change_coordinat(arg0, arg1, arg2, arg3, arg4, arg5, arg6)
{
    if (variable_global_exists("__smh_scr_change_coordinat"))
    {
        if (global.__smh_scr_change_coordinat)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_change_coordinat", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg2 == undefined)
        arg2 = id;
    
    if (arg3 == undefined)
        arg3 = false;
    
    if (arg4 == undefined)
        arg4 = true;
    
    if (arg5 == undefined)
        arg5 = false;
    
    if (arg6 == undefined)
        arg6 = true;
    
    with (arg2)
    {
        var _grid_x = xx div 26;
        var _grid_y = yy div 26;
        
        with (o_controller)
        {
            if (other.is_o_NPC_ancestor || ds_grid_get(posgrid, _grid_x, _grid_y) == arg2)
            {
                ds_grid_set(posgrid, _grid_x, _grid_y, -4);
                scr_collision_clear(newgrid, _grid_x, _grid_y);
            }
        }
        
        scr_enemy_poly_cell_clear(_grid_x, _grid_y);
        is_moving = true;
        force_stop = true;
        xx = arg0;
        yy = arg1;
        
        if (!arg3)
        {
            diff_x = x - xx;
            diff_y = y - yy;
        }
        else
        {
            draw_x = xx;
            draw_y = yy;
        }
        
        x = xx;
        y = yy;
        grid_x = x div 26;
        grid_y = y div 26;
        
        if (!is_o_NPC_ancestor || arg5)
        {
            ds_grid_set(o_controller.posgrid, grid_x, grid_y, arg2);
            scr_collision_add_enemy(o_controller.newgrid, grid_x, grid_y);
            scr_enemy_poly_cell_fill();
            
            if (arg4)
                event_user(5);
        }
        
        if (arg6)
            scr_unitTurnPositionEvents();
        
        isGround = scr_is_ground_unit(x, y);
    }
}
