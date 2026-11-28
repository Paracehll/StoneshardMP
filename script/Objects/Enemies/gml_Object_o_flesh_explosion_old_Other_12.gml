with (instance_create_depth(x, y, 0, o_corpse))
{
    sprite_index = other.death_sprite;
    image_speed = 0;
    image_index = image_number - 1;
    inside_particles = other.inside_particles;
    drawdir = random(360);
    blood_ext = false;
    blood_spr = 2058;
    blood_part_ext = true;
    blood_part_spr = 2068;
    can_resurrect = false;
    x = xstart;
    y = ystart;
}

if (create_blood_pudle)
{
    for (var i = -1; i <= 1; i++)
    {
        for (var j = -1; j <= 1; j++)
        {
            var _x = x + (i * 26);
            var _y = y + (j * 26);
            
            with (instance_create_depth(_x - 13, _y - 13, 0, o_blood_puddle))
            {
                owner = other.owner;
                duration = 6;
            }
        }
    }
}
