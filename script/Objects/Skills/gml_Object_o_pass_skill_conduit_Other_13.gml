event_inherited();

if (instance_exists(target) && is_open && object_is_ancestor(target.object_index, o_unit))
{
    if (scr_instance_exists_in_list(8768, target.buffs))
    {
        if (target.MP > 0)
        {
            var _mp = damage * 0.2;
            var _name = scr_actionsLogGetName(id);
            
            with (target)
                scr_restore_mp(id, -_mp, _name);
            
            with (owner)
                scr_restore_mp(id, _mp, _name);
        }
    }
}
