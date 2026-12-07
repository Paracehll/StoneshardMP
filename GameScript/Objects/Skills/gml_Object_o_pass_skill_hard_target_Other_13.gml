event_inherited();

if (is_open)
{
    with (target)
    {
        repeat (1 + other.is_stack_add)
            scr_temp_effect_update(other.object_index, id, "Hit_Chance", -8, 4, 4);
    }
    
    with (owner)
    {
        repeat (1 + other.is_stack_add)
            scr_temp_effect_update(other.object_index, id, "EVS", 5, 5, 4);
    }
}

is_stack_add = false;
