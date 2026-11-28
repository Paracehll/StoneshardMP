event_inherited();

if (instance_exists(target) && target != owner && target.object_index != o_proselyte_begotten)
{
    scr_pure_damage(id, owner, damage);
    scr_onUnitEffectCreate(target, 1672, -201, 0, 0, true, false);
    
    with (o_b_blood_bond)
    {
        if (target == owner)
            scr_onUnitEffectCreate(target, 42, -201, 0, 0, true, false);
    }
}
