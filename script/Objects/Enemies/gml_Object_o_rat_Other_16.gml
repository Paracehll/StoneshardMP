event_inherited();

repeat (2 + irandom_range(2, 3))
{
    with (instance_create_depth(x, y, 0, o_ratcorpsepiece))
    {
        direction = irandom(360);
        speed = irandom_range(2, 4);
    }
}

repeat (2)
{
    var _x = x + irandom_range(-13, 13);
    var _y = y + irandom_range(-13, 13);
    
    with (instance_create_depth(_x, _y, 0, o_rat_new))
    {
        alarm[0] = -1;
        state = 13;
    }
}
