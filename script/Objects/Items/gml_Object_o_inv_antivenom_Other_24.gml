event_inherited();
audio_play_sound(snd_healing_salve, 3, 0);
scr_effect_create(5930, 10);

with (o_db_poison)
{
    if (is_player(target))
        instance_destroy();
}
