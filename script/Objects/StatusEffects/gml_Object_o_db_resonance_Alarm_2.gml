event_inherited();
var _exist = false;

with (object_index)
{
    if (id != other.id)
    {
        if (target == other.target)
        {
            _exist = true;
            duration = max(duration, other.duration + 1);
        }
    }
}

if (_exist)
{
    destroy_anim = false;
    actionsLogDrop = false;
    instance_destroy();
    exit;
}

resonance = scr_onUnitEffectCreate(target, 296, -302, 0, 0, true);
event_user(0);
