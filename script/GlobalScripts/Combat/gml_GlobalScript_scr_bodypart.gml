function scr_bodypart()
{
    var _xx = scr_round_cell(x) + 13;
    var _yy = scr_round_cell(y) + 13;
    
    for (var i = 0; i < array_length(particles); i += 3)
    {
        for (var j = 0; j < particles[i + 1]; j++)
        {
            with (instance_create_depth(_xx, _yy, 0, particles[i + 2]))
            {
                direction = random(360);
                speed = 5 + random(10);
                sprite_index = other.particles[i];
            }
        }
    }
}
