if (create_blood_pudle)
{
    var _xx = x - 13;
    var _yy = y - 13;
    
    if (!scr_pat_prototype(_xx, _yy) || scr_tile_check_enemy(_xx div 26, _yy div 26))
    {
        with (instance_create_depth(_xx, _yy, 0, o_blood_puddle))
        {
            owner = other.owner;
            duration = 6;
        }
    }
}

var _instance_count = 0;

with (object_index)
{
    if (owner == other.owner)
    {
        _instance_count++;
        
        if (_instance_count > 1)
            break;
    }
}

if (_instance_count == 1)
{
    var _death_sprite = death_sprite;
    var _inside_particles = inside_particles;
    
    with (owner)
    {
        if (HP)
        {
            HP = 0;
            
            with (instance_create_depth(x, y, 0, o_corpse))
            {
                sprite_index = _death_sprite;
                image_speed = 0;
                image_index = image_number - 1;
                inside_particles = _inside_particles;
                drawdir = random(360);
                blood_ext = false;
                blood_spr = 2058;
                blood_part_ext = true;
                blood_part_spr = 2068;
                can_resurrect = false;
                x = xstart;
                y = ystart;
            }
            
            event_user(6);
        }
    }
    
    repeat ((20 + random(10)) * 2)
    {
        var inst = instance_create_depth(x + irandom_range(3, -3), y + irandom_range(3, -3), 0, o_bloodpart);
        
        with (inst)
        {
            direction = random(360) + random_range(-7, 7);
            speed = 3 + random(5) + random(5 + random(10));
        }
    }
}

var luft = 10;

repeat (20)
{
    with (instance_create_depth(x + irandom_range(-luft, luft), y + irandom_range(-luft, luft), 0, o_bloodpart))
        speed = 0;
}

instance_destroy();
