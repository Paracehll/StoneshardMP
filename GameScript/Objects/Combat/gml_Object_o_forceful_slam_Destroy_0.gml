event_inherited();

if (!instance_exists(target) || target.HP < 1)
    scr_skill_call_passive(6631, owner);

with (instance_create_depth(scr_round_cell(xx), scr_round_cell(yy), 0, o_forceful_slam_mark))
{
    scr_audio_play_at(1835);
    owner = other.owner;
    scr_temp_incr_atr("CTA", -1000, 1, owner, owner);
    
    if (!is_player(owner))
        duration = 2;
    
    dir = point_direction(x + 13, y + 13, scr_round_cell(mouse_x) + 13, scr_round_cell(mouse_y) + 13);
}
