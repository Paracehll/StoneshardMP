if (instance_exists(owner) && (!instance_exists(target) || target.HP < 1))
{
    var _mp = 2 * owner.WIL;
    
    with (owner)
    {
        scr_restore_mp(id, (_mp * max_mp) / 100, scr_actionsLogGetNameSkill(other.id));
        scr_effect_create(6091, 1, id, id);
        
        if (is_player() && scr_is_weapon_type_shooting())
            scr_crossbow_insert_bolt(false);
        else
            crossbowIsLoaded = true;
    }
}

event_perform_object(o_target_spell, ev_alarm, 0);
