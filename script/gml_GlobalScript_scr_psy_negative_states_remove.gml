function scr_psy_negative_states_remove()
{
    if (!(room != r_p_tutorial && global.__psy_is_active))
        exit;
    
    with (o_state_negative)
        instance_destroy();
}
