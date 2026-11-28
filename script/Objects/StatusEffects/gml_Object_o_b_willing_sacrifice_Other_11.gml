event_inherited();
var _enemy = -4;

with (o_enemy)
{
    if (id != other.target)
    {
        if (visible)
        {
            scr_restore_hp(id, other.damage, scr_actionsLogGetName(other.id));
            scr_guiAnimation_ext(x, y, 1763, 1, 1, 1, 16777215, 0);
            _enemy = id;
            scr_map_kd_decrease();
        }
    }
}

with (_enemy)
    scr_audio_play_at(1802);
