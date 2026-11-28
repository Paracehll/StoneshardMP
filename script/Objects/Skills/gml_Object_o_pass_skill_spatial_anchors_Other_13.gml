event_inherited();
var _id = id;

if (instance_exists(owner) && instance_exists(target))
{
    if (attack_result == "summon" || target.id == owner.id || instance_is(target, 1409))
    {
        if (!cooldown_is_change)
        {
            if (is_player(owner))
                scr_skill_change_KD(1122, -2);
            else
                scr_skill_change_KD_enemy("Planar_Exchange", -2);
            
            cooldown_is_change = true;
        }
    }
    else if (target.id != owner.id)
    {
        with (target)
        {
            var _mp = (10 * max_hp) / 100;
            scr_restore_mp(id, -_mp);
            
            with (other.owner)
                scr_restore_mp(id, _mp, scr_actionsLogGetName(_id));
        }
    }
}
