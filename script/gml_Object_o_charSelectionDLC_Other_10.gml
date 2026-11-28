if (dlc != -4)
{
    if (steam_initialised())
        steam_activate_overlay_store(scr_dlc_product_resolve_id(dlc));
    else if (galaxy_initialised() || os_type == os_linux)
        url_open("https://www.gog.com/game/stoneshard_character_pack");
    else if (epicgames_initialised())
        url_open("https://store.epicgames.com/p/stoneshard-stoneshard-character-pack-727f8c");
}
