with (target)
{
    if (!scr_passive_skill_is_open(268))
    {
        ds_list_add(lock_skills, true);
        ds_list_add(lock_spells, true);
    }
}

var _stun = scr_instance_exists_in_list(5918, target.buffs);

if (_stun)
{
    with (_stun)
    {
        duration += round(other.duration * 0.3);
        duration = max(duration, max_duration);
    }
    
    instance_destroy();
    exit;
}

event_inherited();

if (!is_load && instance_exists(target))
{
    with (o_pass_skill_never_again)
    {
        if (owner == other.target.id)
        {
            buff_id = other.id;
            event_user(3);
        }
    }
}
