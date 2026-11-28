event_inherited();

with (target)
{
    __dsDebuggerMapClear(other.data);
    ds_map_add(other.data, "Lifesteal", 9);
    
    if (!other.is_load)
    {
        with (scr_guiAnimation_ext(x, y, 1761, 1, 1, 1, 16777215, 0))
            block_disable_frame = image_number - 5;
        
        scr_restore_hp(id, 0.06 * max_hp, scr_actionsLogGetName(other.id));
    }
}

buff_snd = -4;
