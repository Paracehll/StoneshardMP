if (instance_is(target, 3804))
{
    with (target)
    {
        if (isFakeMob)
        {
            alarm_time(alarm_fake_destroy, 1);
            fake_destroy_psy_effect = true;
            fake_destroy_damage_received = true;
        }
    }
}

if (is_player(owner) && scr_two_hands_check() && type != "dualWielding" && instance_exists(target))
{
    if (instance_exists(o_pass_skill_dual_wielding_training) && o_pass_skill_dual_wielding_training.is_open && target.object_index != o_attacked_target)
    {
        var _slot = 4780;
        
        if (scr_is_right_hand_type(type))
        {
            if (!scr_is_weapon_type(type))
                _slot = 4778;
        }
        
        if (type == "any")
            _slot = 4780;
        
        with (instance_create_depth(x, y, 0, o_offhand_atack_skill))
        {
            target = other.target;
            owner = other.id;
            slot = _slot;
            destroy_after_hit = true;
        }
    }
    else
    {
        with (o_db_crowdcontrol)
        {
            if (target != other.target)
                event_user(4);
            else
                is_attack = true;
        }
        
        instance_destroy();
    }
}
else
{
    instance_destroy();
}
