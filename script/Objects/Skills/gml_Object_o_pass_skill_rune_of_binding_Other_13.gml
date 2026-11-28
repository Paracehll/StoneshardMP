if (is_open && instance_exists(owner))
{
    var _stage = 0;
    var _buff = scr_instance_exists_in_list(6097, owner.buffs);
    
    if (instance_exists(_buff))
        _stage = _buff.stage;
    
    if (_stage > 0)
    {
        if (!is_enemy_skill)
            scr_skill_category_change_KD(5848, 2 * _stage);
        else
            scr_skill_category_change_KD_enemy(owner, -2 * _stage, "geomancy");
        
        scr_temp_incr_atr("MP_Restoration", 10 * _stage, 5, owner, owner);
    }
}
