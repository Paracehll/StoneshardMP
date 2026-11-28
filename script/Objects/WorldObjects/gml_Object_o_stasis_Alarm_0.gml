if (instance_exists(owner) && instance_exists(target))
{
    var _duration = is_crit ? 6 : 3;
    
    with (target)
        scr_effect_create(361, scr_skill_get_duration(_duration), id, id);
}

event_inherited();
