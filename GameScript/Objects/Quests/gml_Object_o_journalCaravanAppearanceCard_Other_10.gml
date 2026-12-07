if (!active)
{
    scr_caravanAppearanceSet(partKey, appearanceKey);
    global.caravanAppearanceKeyLast = partKey;
    audio_play_sound(snd_button_click, 3, false);
    var _snd = (partKey == "flag") ? 2445 : 666;
    audio_play_sound(_snd, 3, false);
    
    with (o_journalCaravanAppearanceCard)
        active = false;
    
    with (o_player)
    {
        scr_atr_set_simple("localX", x);
        scr_atr_set_simple("localY", y);
    }
    
    with (o_fogrender)
        event_user(1);
    
    global.position_tag = "caravan";
    scr_smoothRoomChange(room, [4], room_speed / 2, true, room_speed / 2);
    active = true;
}
