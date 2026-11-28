function scr_get_weapon_id_equipped()
{
    with (o_weapon_slot_parent)
    {
        with (children)
        {
            if (equipped)
            {
                if (type != "shield" && type != "arrows" && slot != "arrow" && slot != "bolt" && slot != "sling_ammo" && Material != "cloth")
                    return id;
            }
        }
    }
    
    return -4;
}
