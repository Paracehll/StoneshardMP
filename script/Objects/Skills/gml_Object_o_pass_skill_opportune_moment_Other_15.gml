event_inherited();

if (instance_exists(owner) && can_work)
{
    if (((global.contrattack && owner.counterattack_target == target) || crit_attack) && damage)
    {
        var _mp = -5 + owner.WIL;
        
        with (owner)
            scr_restore_mp(id, (max_mp * _mp) / 100, scr_actionsLogGetName(other.id));
        
        can_work = false;
    }
}
