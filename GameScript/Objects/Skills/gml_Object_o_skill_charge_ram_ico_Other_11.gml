event_inherited();

if (instance_exists(owner))
{
    if (owner.object_index == o_moose)
        sprite_index = s_skills_ram_moose;
    else if (owner.object_index == o_bison)
        sprite_index = s_skills_ram_bison;
}
