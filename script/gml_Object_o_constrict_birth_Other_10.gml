event_inherited();

if (!instance_exists(o_constrict_ground))
{
    with (o_skill_aoe_zone)
    {
        if (main_owner == other.owner)
        {
            visible = false;
            instance_create_depth(x, y, 0, o_constrict_ground);
        }
    }
}

with (owner)
{
    is_cast_spell = 1;
    scr_temp_incr_atr("Knockback_Resistance", 200, 1, id, id);
}
