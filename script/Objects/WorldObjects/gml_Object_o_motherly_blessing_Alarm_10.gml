with (owner)
{
    var _spr = 1722;
    scr_skill_set_animation(_spr, "queen_motherbless", 1, 0);
    scr_audio_play_at(464);
    scr_animationCreate(x, y, 490, depth + 5);
    scr_animationCreate(x, y, 16734, depth - 5, true, true);
}

event_inherited();
