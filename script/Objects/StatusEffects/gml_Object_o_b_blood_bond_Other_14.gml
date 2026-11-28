event_inherited();

if (target == owner)
{
    var _hp = 0.33 * value;
    
    with (o_b_blood_bond)
    {
        if (target != owner)
            scr_restore_hp(target, _hp, scr_actionsLogGetName(id));
    }
}
