if (!is_execute)
{
    if (image_index > (image_number - 2))
    {
        image_index = image_number - 1;
        image_speed = 0;
        scr_preset_create(x - 39, y - 39, "r_prce_p_RightStatueDestroyed", global.presets_map_encounter);
        is_execute = true;
    }
}
