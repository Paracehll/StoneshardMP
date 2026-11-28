event_inherited();

if (!is_disarm)
{
    with (target)
    {
        scr_noise_source_produce(32);
        scr_guiAnimation_ext(x, y, 1031);
    }
}
