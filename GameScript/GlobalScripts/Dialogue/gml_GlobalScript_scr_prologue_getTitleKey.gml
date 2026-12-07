function scr_prologue_getTitleKey()
{
    var _titleKey = "N/A";
    
    switch (room)
    {
        case r_p_tutorial:
            _titleKey = "RamshackleChambers";
            break;
        
        case r_p_archives:
            _titleKey = "Archives";
            break;
        
        case r_p_Waterfall:
            _titleKey = "Transition";
            break;
        
        case r_p_CorruptedChurch:
        case r_AbbeyOfHolyRevelation:
            _titleKey = "CorruptedChapel";
            break;
        
        case r_dungeon_generate:
            _titleKey = (global.floor_counter == 1) ? "OldCatacombs" : "AbbeyCellars";
            break;
    }
    
    return _titleKey;
}
