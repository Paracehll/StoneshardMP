function scr_loot_chestRemoteCrypt()
{
    var lvl = 1;
    var min_lvl = scr_globaltile_dungeon_get("mob_lvl_min");
    var max_lvl = scr_globaltile_dungeon_get("mob_lvl_max");
    var tier = floor((max_lvl + min_lvl) / 2);
    lootScriptShowData(tier);
    var predicat = scr_loot_allweapon();
    
    with (o_player)
        lvl = scr_atr("LVL") + random_range(0, 4);
    
    var _temp_local_var_2 = tier;
    
    with (scr_inventory_add_item(4774))
        scr_container_add_gold(300 + irandom_range(300, 600));
    
    if (scr_chance_value(50))
        scr_inventory_add_weapon(scr_find_weapon_params(15, 25, scr_loot_weapon()));
    else if (scr_chance_value(50))
        scr_inventory_add_weapon(scr_find_weapon_params(15, 25, scr_loot_armor()));
    
    if (scr_chance_value(75))
        scr_inventory_add_item(choose(5177, 5224));
    
    if (scr_chance_value(100))
    {
        var gems = choose(5131, 5129, 5133, 5128);
        var precious = choose(5059, 5060, 5061);
        var goods = choose(5072, 5073, 5075, 5070);
        scr_inventory_add_item(choose(gems, precious, goods));
    }
    
    if (scr_chance_value(50))
    {
        scr_inventory_add_item(choose(8878, 1794, 3363, 243, 1801, 4680), id, -4, true, -4, true, true);
    }
    else
    {
        with (scr_inventory_add_weapon(choose("Jarl Blade", "Royal Sword", "Relict Blade", "Guard Broadsword", "Decorated Saber", "Ancient Scimitar", "Gilded Axe", "Feudal Axe", "Decorated Flanged Mace", "Decorated Warhammer", "Ornate Greatsword", "Espadon", "Faceless Spear", "Decorated Voulge", "Ornate Longaxe", "Exquisite Grandmace", "Relict Polehammer", "Decorated Longbow", "Relic Bow", "Guard Crossbow", "Orient Staff", "Relict Staff", "Hermit Staff", "Guardian Shield", "Sun Shield", "Uroboros Shield", "Engraved Boots", "Decorated Barbute", "Joust Bascinet", "Joust Topfhelm", "Pigfaced Bascinet", "Decorated Sallet", "Mastercrafted Sallet", "Hermit Circlet", "Royal Ranger Gambeson", "Ceremonial Cuirass", "Vagabond Knight Armor", "Joust Armor", "Druid Robe", "Hermit Ring"), UnknownEnum.Value_6))
            scr_inv_atr_set("Duration", irandom_range(35, 60));
    }
    
    if (scr_chance_value(33))
        scr_inventory_add_item(choose(9685, 9687));
    
    scr_random_speech("containerRich");
}

enum UnknownEnum
{
    Value_6 = 6
}
