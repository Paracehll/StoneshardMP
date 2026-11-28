function scr_money_out(arg0, arg1, arg2, arg3 = 4560)
{
    var place_x = scr_round_cell(arg1) + 13;
    var place_y = scr_round_cell(arg2) + 13;
    arg0 = max(1, arg0);
    var r = min(arg0, 4) + max(0, floor((arg0 - 4) / 5));
    
    with (scr_loot_drop(place_x, place_y, arg3))
    {
        var _sprite_index = (arg3 == 1871) ? 17245 : 12292;
        var _owner = id;
        var _targ_x = targ_x;
        var _targ_y = targ_y;
        
        repeat (r)
        {
            with (scr_loot_drop(place_x, place_y, 4562))
            {
                sprite_index = _sprite_index;
                owner = _owner;
                speed = random_range(7, 9);
                targ_x = _targ_x + irandom_range(-5, 5);
                targ_y = _targ_y + irandom_range(-5, 0);
            }
        }
        
        stack = arg0;
        event_user(1);
        return id;
    }
    
    return -4;
}
