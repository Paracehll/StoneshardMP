event_inherited();
var _delay = aoe_alarm_delay;

if (instance_exists(owner) && owner.visible)
{
    with (scr_animation_blocker_create(owner))
        alarm[0] = _delay;
}
