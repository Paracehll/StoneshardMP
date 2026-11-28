function scr_trade_category_init()
{
    global.tradeCategoryMap = __dsDebuggerMapCreate();
    ds_map_set(global.tradeCategoryMap, "all", ["all"]);
    ds_map_set(global.tradeCategoryMap, "weapon", ["weapon", "ammo"]);
    ds_map_set(global.tradeCategoryMap, "armor", ["armor"]);
    ds_map_set(global.tradeCategoryMap, "jewelry", ["jewelry"]);
    ds_map_set(global.tradeCategoryMap, "medicine", ["medicine", "drug"]);
    ds_map_set(global.tradeCategoryMap, "food", ["food", "beverage", "alcohol", "additive"]);
    ds_map_set(global.tradeCategoryMap, "tool", ["tool", "trap"]);
    ds_map_set(global.tradeCategoryMap, "potion", ["potion"]);
    ds_map_set(global.tradeCategoryMap, "scroll", ["scroll", "book", "recipe", "schematic"]);
    ds_map_set(global.tradeCategoryMap, "material", ["material", "ingredient", "herb"]);
    ds_map_set(global.tradeCategoryMap, "valuable", ["valuable", "commodity", "treasure", "hide", "gem"]);
    ds_map_set(global.tradeCategoryMap, "other", ["other", "junk", "bag", "backpack", "flag", "trophy", "resource", "quest"]);
    global.tradeCategoryOrder = __dsDebuggerListCreate();
    ds_list_add(global.tradeCategoryOrder, "all", "weapon", "armor", "jewelry", "medicine", "food", "tool", "potion", "scroll", "material", "valuable", "other");
}
