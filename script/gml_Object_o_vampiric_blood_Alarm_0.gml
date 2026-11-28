if (instance_exists(owner) && instance_exists(target))
{
    var _hp = target.HP;
    var hit;
    
    with (owner)
    {
        scr_hit_deformation(other.target, 5660);
        hit = scr_skill_attack("any");
    }
    
    if (hit && owner.is_deal_damage)
        scr_effect_create(6124, 3, owner, owner);
}

event_inherited();
