if (!instance_exists(owner) || !instance_exists(target))
    exit;

Unholy_Damage = 9;
event_inherited();

if (damage_done > 0)
{
    var _name = scr_actionsLogGetName(id);
    
    if (instance_exists(target))
    {
        if (object_is_ancestor(target.object_index, o_unit))
        {
            with (target)
                scr_restore_mp(id, -other.damage_done, _name);
            
            with (owner)
                scr_restore_mp(id, other.damage_done, _name);
        }
    }
}

event_user(1);
