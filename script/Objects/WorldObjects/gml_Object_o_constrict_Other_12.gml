with (o_skill_aoe_zone)
{
    if (main_owner == other.owner)
    {
        instance_destroy();
        
        with (o_phantom_bats_ground)
            instance_destroy();
    }
}
