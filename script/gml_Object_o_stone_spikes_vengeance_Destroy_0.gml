event_perform_object(o_abstract_stuff, ev_destroy, 0);

with (instance_create_depth(x, y, 0, o_stonespikes_end))
{
    sprite_index = s_bonespikesNEW_end;
    scr_audio_play_at(433);
}
