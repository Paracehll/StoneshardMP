event_inherited();

if (instance_exists(owner))
{
    if (owner.object_index == o_wolf || owner.object_index == o_boar || owner.object_index == o_bison || owner.object_index == o_bandit_dog_elite || owner.object_index == o_gulon)
        sprite_index = s_skills_Dash_animal;
}
