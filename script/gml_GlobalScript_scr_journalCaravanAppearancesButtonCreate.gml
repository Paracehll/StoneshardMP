function scr_journalCaravanAppearancesButtonCreate(arg0, arg1, arg2)
{
    var _button = scr_guiCreateInteractive(arg0, 2745, arg0.depth - 1);
    
    with (_button)
    {
        key = arg2;
        text = ds_map_find_value_ext(global.caravan_appearance_text, key, key);
        guiWidth = arg1;
        event_user(15);
    }
    
    return _button;
}
