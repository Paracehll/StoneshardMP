event_inherited();

if (scr_is_ground_unit(x, y) == 0)
    isGroundLockTurn = true;

if (footsteps_sprite != 9502)
{
    ds_list_add(trail_list, x, y);
    
    if (ds_list_size(trail_list) > 100)
    {
        ds_list_delete(trail_list, 0);
        ds_list_delete(trail_list, 1);
    }
}

if (audio_emitter_exists(sound_emitter))
    audio_emitter_position(sound_emitter, x, y, 0);
