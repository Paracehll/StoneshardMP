with (owner)
{
    scr_audio_play_at(608);
    
    with (scr_guiAnimation(14800, 1, 1, 0))
        scr_set_lt();
}

var _owner = owner;

with (o_enemy)
{
    if (scr_tile_distance(id, _owner) <= 18)
        array_push(other.target_array, id);
}

event_inherited();
