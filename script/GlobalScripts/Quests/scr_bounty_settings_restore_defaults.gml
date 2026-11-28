function scr_bounty_settings_restore_defaults()
{
    if (room == global.mainMenuRoom || object_index != asset_get_index("o_msl_menu_mod"))
    {
        event_user(1);
        exit;
    }
    
    var _contract_enabled = global.bounty_contract_enabled;
    var _difficulty = global.bounty_difficulty;
    event_user(1);
    global.bounty_contract_enabled = _contract_enabled;
    global.bounty_difficulty = _difficulty;
    ini_open("msl_menu_mod.ini");
    ini_write_real("赏金模式", "bounty_contract_enabled", _contract_enabled);
    ini_write_string("赏金模式", "bounty_difficulty", _difficulty);
    ini_close();
}
