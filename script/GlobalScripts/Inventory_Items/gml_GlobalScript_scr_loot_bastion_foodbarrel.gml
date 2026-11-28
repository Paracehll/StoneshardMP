function scr_loot_bastion_foodbarrel()
{
    var lvl = 1;
    var min_lvl = scr_globaltile_dungeon_get("mob_lvl_min");
    var max_lvl = scr_globaltile_dungeon_get("mob_lvl_max");
    var tier = floor((max_lvl + min_lvl) / 2);
    lootScriptShowData(tier);
    
    repeat (1 + scr_chance_value(25))
        scr_inventory_add_item(choose(4937, 4942, 4945, 4952, 4948, 4955, 4959, 1701, 1880));
}
