function scr_journalStatsButtonCreate(arg0, arg1, arg2)
{
    var _button = scr_guiCreateInteractive(arg0, 1222, arg0.depth - 1);
    
    with (_button)
    {
        categoryKey = arg2;
        key = categoryKey;
        text = scr_characterStatsGetCategory(arg2);
        guiWidth = arg1;
        event_user(15);
    }
    
    return _button;
}
