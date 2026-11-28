event_inherited();

if (is_open)
{
    with (o_runic_boulder)
    {
        if (ds_list_empty(aura))
            scr_create_aura_zone(id, 1, 15);
    }
}
