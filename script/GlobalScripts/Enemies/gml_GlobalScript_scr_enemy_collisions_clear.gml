function scr_enemy_collisions_clear(arg0)
{
    with (arg0)
    {
        if (!is_destroy_collision_clear)
            break;
        
        var _x1 = x div 26;
        var _y1 = y div 26;
        var _x2 = xx div 26;
        var _y2 = yy div 26;
        var _x3 = xprevious div 26;
        var _y3 = yprevious div 26;
        scr_enemy_poly_cell_clear();
        
        with (o_controller)
        {
            scr_collision_clear(newgrid, _x1, _y1);
            scr_collision_clear(newgrid, _x2, _y2);
            scr_collision_clear(newgrid, _x3, _y3);
            
            if (ds_grid_get_ext(posgrid, _x1, _y1) == arg0)
                ds_grid_set_ext(posgrid, _x1, _y1, -4);
            
            if (ds_grid_get_ext(posgrid, _x2, _y2) == arg0)
                ds_grid_set_ext(posgrid, _x2, _y2, -4);
            
            if (ds_grid_get_ext(posgrid, _x3, _y3) == arg0)
                ds_grid_set_ext(posgrid, _x3, _y3, -4);
        }
    }
}
