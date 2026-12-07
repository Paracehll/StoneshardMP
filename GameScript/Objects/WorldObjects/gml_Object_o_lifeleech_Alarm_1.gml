with (owner)
{
    scr_guiAnimation_ext(x, y, 1751, 1, 1, 0, 16777215, 0);
    scr_lifesteal(other.steal, id, 100);
    scr_audio_play_at(1789);
}

instance_destroy();
