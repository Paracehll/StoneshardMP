if (image_index > cast_frame)
{
    if (!is_execute)
    {
        with (o_church_zombie)
        {
            scr_guiAnimation_ext(x, y, 224, 1, 1, 0, 16777215, 0);
            scr_audio_play_at(74);
            scr_restore_hp(id, 0.33 * max_hp);
            scr_temp_incr_atr("Weapon_Damage", 33, 2, id, id);
        }
        
        is_execute = true;
    }
}
