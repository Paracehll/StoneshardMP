light = scr_light_constructor(0, 0, -10050, 7096);

with (light)
{
    owner = other.owner;
    light_parent_instance = owner;
    light_radius = 5;
    light_is_active = false;
    
    if (owner.isFakeMob)
        is_light_to_remove_from_array = true;
}
