function scr_journalCaravanAppearanceCardCreate(arg0, arg1, arg2, arg3, arg4)
{
    var _card = scr_guiCreateInteractive(arg0, 840, arg0.depth - 1);
    
    with (_card)
    {
        partKey = arg1;
        appearanceKey = arg2;
        idName = arg3 + arg2;
        appearanceSpriteIndex = sprite_get_index(arg4 + string(arg2), -1);
        event_user(1);
    }
    
    return _card;
}
