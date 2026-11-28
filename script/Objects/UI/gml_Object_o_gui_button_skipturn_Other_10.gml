with (o_player)
{
    if (scr_instance_exists_in_list(5925))
    {
        with (o_Meditative_Attitude)
        {
            image_index = 0;
            scr_guiInteractiveEventPerform(id, 4);
            image_index = 1;
            break;
        }
        
        if (!scr_is_rest())
            scr_skip_turn();
    }
    else if (!scr_rest_disable(5376))
    {
        scr_skip_turn();
    }
}
