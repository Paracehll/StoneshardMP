var _tactic_exist = false;

with (o_b_tactics_def)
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
        scr_temp_effect_update(other.object_index, id, "Weapon_Damage", 20, 3, 1, 1);
}

if (!is_load)
{
    var _count = 0;
    
    with (owner)
    {
        scr_guiAnimation_ext(x, y, 1024, 1, 1);
        
        if (is_player())
            _count = scr_enemy_count_player(VSN);
        else
            _count = scr_enemy_count_around(VSN);
    }
    
    stage = 5;
    duration = 6 + (1 * _count) + scr_stance_training(target);
    
    if (!_tactic_exist && instance_exists(target) && !target.buffs_is_change)
        duration++;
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
