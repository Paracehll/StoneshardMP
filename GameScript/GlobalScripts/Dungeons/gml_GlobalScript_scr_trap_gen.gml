function scr_trap_gen()
{
    var xx = scr_round_cell(x - (sprite_width / 2));
    var yy = scr_round_cell(y - (sprite_height / 2));
    
    for (var i = 0; i <= (sprite_width / 26); i++)
    {
        for (var j = 0; j <= (sprite_height / 26); j++)
        {
            if (random(100) < argument[0])
            {
                if (!collision_rectangle(xx + (26 * i), yy + (26 * j), xx + (26 * i) + 26, yy + (26 * j) + 26, o_barrier, 0, 0))
                    instance_create_depth(xx + (26 * i), yy + (26 * j), 0, choose(argument[1], argument[2]));
            }
        }
    }
}
