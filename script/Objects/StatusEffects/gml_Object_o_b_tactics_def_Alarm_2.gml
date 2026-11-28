var _tactic_exist = false;

with (o_b_tactics_off)
{
    if (target == other.target)
    {
        instance_destroy();
        _tactic_exist = true;
    }
}

with (target)
{
    if (_tactic_exist && scr_stance_training(id))
        scr_skill_call_passive(6579);
}

if (!is_load)
{
    var _count = 0;
    
    with (owner)
    {
        if (is_player())
            _count = scr_enemy_count_player(VSN);
        else
            _count = scr_enemy_count_around(VSN);
    }
    
    stage = 5;
    duration = 6 + (_count * 1) + scr_stance_training(target);
    
    if (!_tactic_exist && instance_exists(target) && !target.buffs_is_change)
        duration++;
    
    with (owner)
        scr_guiAnimation_ext(x, y, 1018, 1, 1);
}

event_inherited();

if (_tactic_exist)
{
    scr_atr_calc(target);
    
    with (o_skill_ico)
    {
        event_user(7);
        event_user(15);
    }
    
    with (o_character_panel)
        event_user(10);
}
