if (minibossTrophy == -4)
{
    var _name = scr_GetMobParametr("trophy");
    
    if (is_string(_name))
        minibossTrophy = __asset_get_index("o_loot_" + _name);
}
