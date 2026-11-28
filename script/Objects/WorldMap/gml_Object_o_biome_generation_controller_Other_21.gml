with (o_bush)
    event_user(9);

with (c_oaklog)
    event_user(9);

with (c_pine)
{
    scr_spawnSticks(7694);
    
    if (scr_chance_value(2))
        instance_create_depth(x + choose(-52, 52), y + choose(-26, 26), 0, o_coneGrow);
}

with (c_linden)
    scr_spawnSticks(7697);

with (c_oak_brown_bottom)
    scr_spawnSticks(7694);

with (c_oak_black_bottom)
    scr_spawnSticks(7697);
