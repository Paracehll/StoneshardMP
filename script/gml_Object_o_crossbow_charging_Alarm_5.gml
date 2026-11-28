event_inherited();

if (image_index == 0)
{
    if (scr_crossbow_is_armed() == 1)
    {
        sprite_index = s_spec7;
        is_load = true;
        name = name_no_load;
        desc = desc_no_load;
    }
    else if (((scr_is_weapon_type_shooting() && scr_crossbow_is_armed() == 0) && scr_check_hand_slot(4780, "bolt")) || scr_check_hand_slot(4778, "bolt"))
    {
        sprite_index = s_spec6;
        is_load = false;
        name = name_is_load;
        desc = desc_is_load;
    }
    else
    {
        image_index = 1;
    }
}
