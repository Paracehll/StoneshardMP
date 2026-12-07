if (instance_exists(o_player))
{
    if (alarm[5] <= 0 && ds_list_empty(o_player.lock_turn))
    {
        event_inherited();
        var _sound = 2469;
        audio_play_sound(_sound, 4, false);
    }
}
