function scr_selfcell(arg0, arg1 = 5376)
{
    with (arg1)
    {
        var _x = x / 26;
        var _y = y / 26;
        
        with (o_controller)
        {
            if (arg0)
                scr_collision_add(newgrid, _x, _y);
            else
                scr_collision_clear(newgrid, _x, _y);
        }
    }
}

function scr_selfcell_enemy(arg0, arg1 = 5376)
{
    with (arg1)
    {
        var _x = x / 26;
        var _y = y / 26;
        
        with (o_controller)
        {
            if (arg0)
                scr_collision_add_enemy(newgrid, _x, _y);
            else
                scr_collision_clear(newgrid, _x, _y);
        }
    }
}

function scr_selfcell_swap(arg0, arg1 = 5376)
{
    with (arg1)
    {
        var _x = x / 26;
        var _y = y / 26;
        
        with (o_controller)
        {
            if (arg0)
                scr_collision_add(newgrid, _x, _y, 1000000, true, -4);
            else
                scr_collision_clear(newgrid, _x, _y, false);
        }
    }
}
