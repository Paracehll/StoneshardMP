if (inside_preditor)
{
    target = o_player.id;
    scr_allturn();
}

inside_preditor = false;

if (object_index == o_webtrap)
    scr_audio_play_at(2576);
else
    scr_audio_play_at(1758);

diss = 200;
scr_unitInterractImpact(target, id);
alarm[2] = room_speed * 0.25;
