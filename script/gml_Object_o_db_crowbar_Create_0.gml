event_inherited();
scr_buff_atr("o_db_immob", "o_db_immob");
buff_snd = 1238;
stack = 1;
animation = -4;
integrate = 0;
snd = -4;
actionsLogPickup = false;
actionsLogDrop = false;
draw_duration = false;
have_duration = false;

with (o_player)
{
    other.animation = scr_animationCreate(x, y, 2881, depth - 100, false, false, true);
    other.animation.fogCutSprite = true;
    scr_audio_play_at(2358);
}
