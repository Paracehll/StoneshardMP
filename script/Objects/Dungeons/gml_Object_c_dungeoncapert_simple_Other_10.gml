var _width = sprite_width / 3;
var _height = sprite_height / 3;

for (var i = 0; i < array_length(particles); i += 3)
{
    for (var j = 0; j < particles[i + 1]; j++)
    {
        with (instance_create_depth(x + (sprite_width / 2) + irandom_range(-_width, _width), y + (sprite_height / 2) + irandom_range(-_height, _height), 0, particles[i + 2]))
        {
            direction = random(360);
            speed = 3 + random(4);
            sprite_index = other.particles[i];
        }
    }
}

instance_destroy();
