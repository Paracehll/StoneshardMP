with (o_player)
    lock_movement = false;

if (instance_exists(door) && scr_tile_distance_min(5376, door) == 1)
{
    with (door)
    {
        if (!object_is_ancestor(object_index, o_trap))
        {
            is_lock = false;
            event_user(3);
            audio_play_sound(other.unlock_snd, 3, 0);
            diss = 200;
            ediss = diss;
        }
        else
        {
            disarm_chance += 100;
            inside_preditor = true;
            event_user(5);
            inside_preditor = false;
        }
    }
    
    event_inherited();
}
else
{
    event_user(15);
}
