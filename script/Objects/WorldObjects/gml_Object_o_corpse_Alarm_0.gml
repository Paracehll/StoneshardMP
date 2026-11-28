event_inherited();
index = random(sprite_get_number(s_bloodpuddle));
visible = isGround == 1;

if (instance_exists(o_player) && blood_emit)
    scr_blood_emit(3 + random(6), 5 + random(10), point_direction(o_player.x, o_player.y, x, y) + 90, 5);

if (!roomEntityIsLoaded && delete_collision)
{
    with (o_controller)
        scr_collision_clear(newgrid, other.x div 26, other.y div 26);
}

if (isGround == -1)
{
    instance_create_depth(x, y, 0, o_water_bilp);
    scr_audio_play_at(choose(649, 635, 2564, 627));
    
    if (object_is(object_index, 3798))
    {
        visible = false;
        isGround = 1;
        instance_destroy(bloodRender);
        bloodRender = -4;
    }
    else
    {
        instance_destroy();
    }
}
