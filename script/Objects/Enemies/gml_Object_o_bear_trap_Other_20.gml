event_inherited();

if (is_disarm == false)
{
    depth = -y + 18;
    scr_audio_play_at(1151);
    scr_characterStatsUpdateAdd("usedTraps", 1);
}
