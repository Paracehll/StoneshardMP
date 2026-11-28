if (!instance_exists(o_player))
    exit;

event_inherited();

if (is_open && scr_two_hands_check() && can_work)
{
    can_work = false;
    var _is_transit = is_transit;
    
    with (o_db_crowdcontrol)
    {
        if (target == other.target)
        {
            _is_transit = true;
            break;
        }
    }
    
    if (_is_transit)
    {
        var _name = scr_actionsLogGetName(id);
        scr_restore_hp(owner, (owner.max_hp * math_round(0.5 * owner.Vitality)) / 100, _name);
        scr_restore_mp(owner, (owner.max_mp * math_round(1.5 * owner.WIL)) / 100, _name);
        var _target = -4;
        
        with (o_enemy)
        {
            if (scr_tile_distance(id, 5376) == 1)
            {
                if (HP >= 1 && !scr_instance_exists_in_list(5927) && !is_neutral && is_player_enemy)
                {
                    _target = id;
                    break;
                }
            }
        }
        
        if (_target != -4)
        {
            with (owner)
                scr_two_hands_attack(_target, true);
            
            scr_effect_create(5927, 0, _target, owner);
        }
    }
}
