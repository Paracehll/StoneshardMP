if (instance_exists(owner) && instance_exists(target) && target != owner.owner)
{
    with (target)
    {
        if (object_is_ancestor(object_index, o_enemy))
        {
            scr_temp_incr_atr("Physical_Resistance", -5, 1, id, id);
            scr_temp_incr_atr("Stun_Resistance", -5, 1, id, id);
            scr_temp_incr_atr("Knockback_Resistance", -5, 1, id, id);
        }
    }
}
