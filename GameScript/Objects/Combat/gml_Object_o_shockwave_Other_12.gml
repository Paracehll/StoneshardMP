with (o_ancientTroll)
    scr_skill_set_animation(17104, "aIdle");

with (o_skill_aoe_zone)
{
    if (main_owner == other.owner)
    {
        instance_destroy();
        
        with (o_shockwave_tile)
            is_idle = false;
    }
}
