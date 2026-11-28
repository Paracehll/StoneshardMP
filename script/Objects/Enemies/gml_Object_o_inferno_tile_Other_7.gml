if (!is_execute)
{
    var _spr = choose(1361, 1364);
    
    if (sprite_index != _spr)
    {
        sprite_index = _spr;
        scr_set_lt();
    }
    
    with (instance_create_depth(x + irandom_range(-3, 3), y, 0, o_firemagick_paricle))
    {
        speed = 1 + random(2);
        direction = random_range(45, 145);
    }
}
else
{
    instance_destroy();
}
