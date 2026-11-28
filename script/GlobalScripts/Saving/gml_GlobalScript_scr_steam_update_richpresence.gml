global.steam_richpresence_session_ready = false;

function __live_wrapper_steam_set_rich_presence(arg0, arg1)
{
    steam_set_rich_presence(arg0, arg1);
}

function __live_wrapper_steam_clear_rich_presence()
{
    steam_clear_rich_presence();
}

function scr_steam_update_richpresence()
{
    var rpc_set = __live_wrapper_steam_set_rich_presence;
    var rpc_clear = __live_wrapper_steam_clear_rich_presence;
    
    if (room == START || room == r_logo || room == r_logo2 || room == r_credits || room == r_save_error || room == r_main_menu || room == r_disclaimer || room == r_disclaimer2 || room == r_main_menu_prologue)
    {
        rpc_set("GAMESTATUS", "Overlay_AtMainMenu");
        rpc_set("steam_display", "#StatusWithoutCharacterInfo");
        exit;
    }
    
    if (!global.steam_richpresence_session_ready)
        exit;
    
    var _name_key = scr_atr("nameKey");
    var _is_choosing_character = __is_undefined(_name_key);
    var _gamemode_string = global.permadeathMode ? "Permadeath" : "Normal";
    var _is_dead = !_is_choosing_character && !instance_exists(o_player);
    
    if ((0 || global.playerGridX == -4) && _is_choosing_character)
        exit;
    
    if (_is_choosing_character)
    {
        rpc_set("GAMESTATUS", "Overlay_ChoosingCharacter");
        rpc_set("steam_display", "#StatusWithoutCharacterInfo");
        exit;
    }
    
    rpc_set("LVL", scr_atr("LVL"));
    rpc_set("CHARNAME", _name_key);
    rpc_set("GAMEMODE", _gamemode_string);
    var _location = "N/A";
    
    if (0 || global.playerGridX == -4)
        _location = scr_prologue_getTitleKey();
    else
        _location = (scr_caravanPositionGetDistance() == 0) ? "CaravanCamp" : scr_glmap_getTitleKey();
    
    if (_location != "N/A")
    {
        rpc_set("STATUS_LOCATION", _location);
        rpc_set("steam_display", "#StatusWithCharacterLocation");
    }
    else
    {
        rpc_set("steam_display", "#StatusWithCharacterInfo");
    }
}
