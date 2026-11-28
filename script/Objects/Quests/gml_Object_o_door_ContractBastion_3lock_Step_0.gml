if (sprite_index == s_door_ContractBastion_Nolock)
    event_inherited();
else
    event_perform_object(o_broken_interact_stuff, ev_step, ev_step_normal);
