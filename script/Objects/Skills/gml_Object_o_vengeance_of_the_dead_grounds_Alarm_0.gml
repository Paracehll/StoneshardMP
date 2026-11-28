sprite_index = s_bonespikesNEW_hit;
scr_set_lt();

if (!audio_is_playing(snd_manticore_vengeanceofthedead_bonespikes))
    scr_audio_play_at(2497);

with (instance_create_depth(x, y, 0, o_stonespikescracks))
{
    other.cracks = id;
    owner = other.id;
}
