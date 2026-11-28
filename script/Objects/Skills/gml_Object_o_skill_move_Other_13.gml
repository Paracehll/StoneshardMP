is_cast = true;

with (o_player)
{
    scr_change_coordinat(scr_round_cell(mouse_x) + 13, scr_round_cell(mouse_y) + 13, id, false, true, false, false);
    scr_skill_call_buff(6102);
    scr_skill_call_buff(8012);
    scr_skill_call_buff(1663);
}

with (o_fogrender)
    event_user(2);

audio_play_sound(snd_skill_sweep_move, 4, 0);
event_user(15);
