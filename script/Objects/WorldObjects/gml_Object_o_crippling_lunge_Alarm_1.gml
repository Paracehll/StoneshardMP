with (target)
    is_take_injury = false;

if (instance_exists(owner) && instance_exists(target))
{
    with (owner)
    {
        scr_skill_attack("axe");
        
        if (is_player())
        {
            with (o_player)
                event_user(5);
            
            with (o_fogrender)
                event_user(2);
            
            if (!other.target.is_take_injury)
            {
                with (o_skill_crippling_lunge)
                {
                    var _kd = scr_get_value_Dmap(skill, "KD");
                    scr_set_kd(skill, "KD", _kd - 4);
                }
                
                with (o_skill_crippling_lunge_ico)
                {
                    var _kd = scr_get_value_Dmap(skill, "KD");
                    scr_set_kd(skill, "KD", _kd - 4);
                }
            }
        }
    }
}

event_perform_object(o_target_spell, ev_alarm, 0);
