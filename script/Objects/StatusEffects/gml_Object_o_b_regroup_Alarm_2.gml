event_perform_object(o_buff, ev_alarm, 2);

if (!is_load)
{
    var _stage = 1;
    scr_skill_call_buff(6075, owner);
    
    if (is_player(target))
    {
        var _count = scr_enemy_count_player(3);
        
        if (_count > 0)
            _stage += (scr_skill_category_change_KD(5822, _count) - 1);
    }
    else
    {
        with (target)
        {
            var _enemy_count = scr_enemy_count_around(3);
            
            if (_enemy_count > 0)
                _stage += (scr_skill_category_change_KD_enemy(id, -_enemy_count, "spear") - 1);
        }
    }
    
    stage = _stage;
    var _block_recovery = math_round(2 * owner.Vitality);
    
    with (target)
        scr_block_restore(_block_recovery);
    
    with (owner)
        scr_guiAnimation_ext(x, y, 1149, 1, 1);
    
    event_user(5);
}
