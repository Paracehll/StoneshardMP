event_inherited();
duration = min(duration, 360);
var _fire = scr_instance_exists_in_list(5912, target.buffs);

with (_fire)
{
    duration -= other.duration;
    
    if (duration <= 0)
    {
        other.duration = -duration;
        instance_destroy();
    }
    else
    {
        with (other.id)
            instance_destroy();
    }
}
