if (!is_player(owner))
    target = owner;

var _dur = scr_skill_get_duration(8, owner);

if (instance_exists(owner) && is_crit)
    _dur *= max(1, owner.Miracle_Power / 100);

with (target)
    scr_effect_create(3968, _dur, id, id);

event_inherited();
