if (!is_created && instance_exists(owner))
{
    is_created = true;
    target = scr_tile_get_instance(xx, yy, 0, 0);
    var dur = 6;
    
    if (is_crit)
        dur *= max(1, owner.Miracle_Power / 100);
    
    Unholy_Damage = 6;
    Caustic_Damage = 6;
    event_inherited();
    
    if (instance_exists(target) && object_is_ancestor(target.object_index, o_unit))
    {
        if (target.subfaction_key != "Vampire" && target.subfaction_key != "Undead")
        {
            scr_skill_damage();
        }
        else if (target.subfaction_key == "Vampire")
        {
            var _name = scr_actionsLogGetName(id);
            
            with (target)
            {
                scr_restore_hp(id, 0.09 * max_hp, _name);
                scr_restore_mp(id, 0.09 * max_mp, _name);
            }
        }
    }
}
