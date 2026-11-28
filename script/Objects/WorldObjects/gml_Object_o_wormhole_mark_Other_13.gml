if (self.__check_for_cutscene_blocker())
{
    teleport_delayed_via_cutscene = true;
    exit;
}

if (!can_work)
    exit;

duration--;

if (force || duration <= 0)
{
    global.skill_can_cast = false;
    scr_animation_blocker_create();
    can_work = false;
    var _owner = owner;
    
    with (target)
    {
        with (scr_instance_exists_in_list(5204))
            _owner = owner;
    }
    
    owner = _owner;
}

if (force)
{
    alarm[3] = 5;
}
else if (duration <= 0)
{
    if (is_visible(target, true))
        alarm[3] = 5;
    else
        event_perform(ev_alarm, 3);
}
