event_inherited();

if (is_open && !save_counter)
{
    save_counter = 90;
    
    if (buff_id != -4 && instance_exists(buff_id))
    {
        with (buff_id)
            instance_destroy();
    }
}

buff_id = -4;
