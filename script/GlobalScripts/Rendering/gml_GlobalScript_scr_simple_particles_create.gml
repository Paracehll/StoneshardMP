function scr_simple_particles_create()
{
    var _unitCollisionEnabled = true;
    
    if (argument_count > 2)
        _unitCollisionEnabled = argument[2];
    
    repeat (argument[1])
    {
        with (instance_create_depth(x + random_range(6, -6), y + random_range(6, -6), 0, o_bricks_part))
        {
            direction = random(360);
            
            if (argument_count > 3)
                speed = argument[3];
            else
                speed = 3 + random(6);
            
            sprite_index = argument[0];
            unitCollisionEnabled = _unitCollisionEnabled;
        }
    }
}
