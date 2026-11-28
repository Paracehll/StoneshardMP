if (instance_exists(owner) && instance_exists(target))
{
    scr_skill_call_buff(6068, owner);
    var _daze, _stun;
    
    with (target)
    {
        _daze = scr_instance_exists_in_list(5920);
        _stun = scr_instance_exists_in_list(5918);
    }
    
    with (owner)
    {
        scr_hit_deformation(other.target, 5660);
        
        if (scr_skill_attack("mace") && is_deal_damage)
        {
            if (_daze)
            {
                with (_daze)
                    scr_modifer_duration_change(3);
            }
            
            if (_stun)
            {
                with (_stun)
                    duration++;
            }
            
            with (other.target)
            {
                if (is_player())
                {
                    with (o_skill_ico)
                    {
                        if (is_open && !passive)
                            scr_set_kd(skill, "KD", maxKD);
                    }
                    
                    with (o_skill)
                        scr_set_kd(skill, "KD", maxKD);
                }
                else if (!scr_passive_skill_is_open(268))
                {
                    for (var i = 0; i < array_length(skill_id_name); i++)
                    {
                        var _skill = skill_id_name[i];
                        scr_set_kd(_skill, "KD", scr_get_value_Dmap(_skill, "max_KD"));
                    }
                }
            }
        }
    }
    
    event_inherited();
}
else
{
    event_inherited();
}
