function scr_create_aoe_indicator_only(arg0, arg1, arg2)
{
    var _owner = id;
    var i = -arg1;
    
    while (i <= arg1)
    {
        var j = -arg1;
        
        while (j <= arg1)
        {
            with (instance_create_depth(arg0.x + (26 * i), arg0.y + (26 * j), 0, o_skill_aoe_zone_indicator))
            {
                if (i == 0 && j == 0)
                    is_main = true;
                
                always_visible = arg2;
                owner = _owner;
                is_square = true;
                main_owner = arg0;
                shift_x = 26 * i;
                shift_y = 26 * j;
                is_moving = true;
                owner_is_player = is_player(main_owner);
                event_perform(ev_step, ev_step_normal);
            }
            
            j += 1;
        }
        
        i += 1;
    }
}
