with (target)
{
    if (scr_chance_value(50, 1))
    {
        var rx = choose(x - 26, x, x + 26);
        var ry = choose(y - 26, y, y + 26);
        
        if (rx == x && ry == y)
            rx = choose(x + 26, x - 26);
        
        scr_turn(rx, ry);
    }
}

event_inherited();
