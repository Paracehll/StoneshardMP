if (!instance_exists(o_player))
{
    alarm[1] = 7;
    exit;
}

if (!can_rot || instance_exists(o_dungeon_controller))
    exit;

var _days = scr_timeGetPassed(timestamp, 3);

if (_days >= 4)
{
    instance_destroy();
    exit;
}

if (_days >= 1)
{
    if (sprite_exists(rotten_sprite))
    {
        sprite_index = rotten_sprite;
        can_resurrect = false;
        
        if (isGround == 1 && instance_exists(o_biome_generation_controller) && collision_circle(x, y, 78, o_bird_parent, false, false) == -4)
        {
            with (scr_enemy_create(x, y, 7874, false))
                image_xscale = choose(-1, 1);
        }
    }
    
    timestamp = scr_timeGetTimestamp();
}
