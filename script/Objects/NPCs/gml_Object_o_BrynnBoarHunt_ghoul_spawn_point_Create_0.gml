event_inherited();

if (scr_quest_get_progress("BrynnBoarHunt", "BrynnBoarHunt_FindBoar") <= 0)
    scr_audio_play_at_loop(272, 520);
