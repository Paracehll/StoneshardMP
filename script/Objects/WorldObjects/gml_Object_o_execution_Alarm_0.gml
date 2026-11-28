if (instance_exists(owner) && instance_exists(target))
{
    scr_skill_call_buff(6067, owner);
    
    with (owner)
    {
        scr_skill_hit();
        var hit = scr_skill_attack(other.type);
    }
    
    var _hp = owner.WIL * 2.5;
    var _name = scr_actionsLogGetNameSkill(id);
    
    with (target)
    {
        if (HP <= 0)
        {
            scr_blood_emit(23, 10 + random(5), 30, part_order);
            scr_blood_emit(23, 10 + random(5), 150, part_order);
            
            with (other.owner)
                scr_restore_mp(id, (_hp * max_mp) / 100, _name);
        }
    }
}

event_inherited();
