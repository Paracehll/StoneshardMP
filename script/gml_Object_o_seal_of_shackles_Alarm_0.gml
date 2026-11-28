target = scr_skill_reflection(target);
var _dur = 6;

if (instance_exists(owner) && is_crit)
    _dur *= max(1, owner.Miracle_Power / 100);

with (target)
{
    scr_effect_create(3045, _dur, id, other.owner);
    
    if (reflection_attacker && is_player(other.owner))
        scr_npc_disorder();
}

event_inherited();
