function scr_bounty_shop_runtime_init()
{
    var _item = argument[0];
    
    if (!instance_exists(_item))
        return false;
    
    var _zero_fields = ["Food_BP", "Beverage_BP", "Alcohol_BP", "Medicine_BP", "Jewelry_BP", "Valuable_BP", "Drug_BP", "Scroll_BP", "Junk_BP", "Ingredient_BP", "Commodity_BP", "Curse_BP", "Treasure_BP", "Treatise_BP", "Weapon_BP", "Armor_BP", "Book_BP", "Material_BP", "Tool_BP", "Bag_BP", "Backpack_BP", "Additive_BP", "Ammo_BP", "Herb_BP", "Recipe_BP", "Schematic_BP", "Wheat_BP", "Coal_BP", "Salt_BP", "Timber_BP", "Ale_BP", "Wine_BP", "Cider_BP", "Gold_BP", "Silver_BP", "Metal_BP", "Leather_BP", "Cloth_BP", "Wood_BP", "Gem_BP", "Food_BP_Mod", "Beverage_BP_Mod", "Alcohol_BP_Mod", "Medicine_BP_Mod", "Weapon_BP_Mod", "Armor_BP_Mod", "Jewelry_BP_Mod", "Valuable_BP_Mod", "Drug_BP_Mod", "Ingredient_BP_Mod", "Commodity_BP_Mod", "Material_BP_Mod", "Herb_BP_Mod", "Tool_BP_Mod", "Gold_BP_Mod", "Silver_BP_Mod", "Metal_BP_Mod", "Leather_BP_Mod", "Cloth_BP_Mod", "Wood_BP_Mod", "Gem_BP_Mod", "Wheat_BP_Mod", "Coal_BP_Mod", "Salt_BP_Mod", "Timber_BP_Mod", "Ale_BP_Mod", "Wine_BP_Mod", "Cider_BP_Mod", "Food_SP_Mod", "Beverage_SP_Mod", "Alcohol_SP_Mod", "Medicine_SP_Mod", "Weapon_SP_Mod", "Armor_SP_Mod", "Jewelry_SP_Mod", "Valuable_SP_Mod", "Drug_SP_Mod", "Ingredient_SP_Mod", "Treatise_SP_Mod", "Commodity_SP_Mod", "Material_SP_Mod", "Tool_SP_Mod", "Ammo_SP_Mod", "Gold_SP_Mod", "Silver_SP_Mod", "Metal_SP_Mod", "Leather_SP_Mod", "Cloth_SP_Mod", "Wood_SP_Mod", "Gem_SP_Mod", "Wheat_SP_Mod", "Coal_SP_Mod", "Salt_SP_Mod", "Timber_SP_Mod", "Ale_SP_Mod", "Wine_SP_Mod", "Cider_SP_Mod", "Armor_Supply", "Weapon_Supply", "Food_Supply", "Medicine_Supply", "Alcohol_Supply", "Tool_Supply", "Commodity_Supply", "Wheat_Supply", "Salt_Supply", "Timber_Supply", "Coal_Supply", "Ale_Supply", "Wine_Supply", "Cider_Supply", "Armor_Demand", "Weapon_Demand", "Food_Demand", "Medicine_Demand", "Alcohol_Demand", "Tool_Demand", "Commodity_Demand", "Wheat_Demand", "Salt_Demand", "Timber_Demand", "Coal_Demand", "Ale_Demand", "Wine_Demand", "Cider_Demand"];
    
    for (var _i = 0; _i < array_length(_zero_fields); _i++)
        variable_instance_set(_item, _zero_fields[_i], 0);
    
    var _list_fields = ["buying_loot_category", "buying_loot_object", "buying_loot_material", "buying_material_list", "item_bp_mod_list", "item_sp_mod_list", "singular_stock_list"];
    
    for (var _i = 0; _i < array_length(_list_fields); _i++)
    {
        var _field = _list_fields[_i];
        
        if (!variable_instance_exists(_item, _field) || !ds_exists(variable_instance_get(_item, _field), ds_type_list))
            variable_instance_set(_item, _field, __dsDebuggerListCreate());
    }
    
    var _occupation_key = "bounty_shop_remote";
    
    if (variable_global_exists("npc_info") && ds_exists(global.npc_info, ds_type_map))
    {
        if (global.language == 3)
            ds_map_set(global.npc_info, _occupation_key, "远程赏金商会");
        else
            ds_map_set(global.npc_info, _occupation_key, "Remote Bounty Guild");
    }
    
    with (_item)
    {
        if (ds_list_empty(buying_loot_category))
            scr_buying_loot_category("weapon", "armor", "jewelry", "medicine", "food", "beverage", "alcohol", "drug", "tool", "ammo", "valuable", "ingredient", "material", "commodity", "book", "treatise", "scroll", "herb");
        
        Trade_Hovers = true;
        can_repair = false;
        is_dialog = false;
        avatar = asset_get_index("s_bounty_shop_avatar");
        occupation = _occupation_key;
        show_town = false;
        show_faction = false;
        faction_key = "BountyGuild";
        Stolen_Goods = true;
        is_buys_curse_item = false;
        Buying_Tags = "";
        Buying_Quality = "";
        Buying_Tier = 0;
        Durability_Threshold = 0;
        Material_Spec = ["all"];
        Price_Fluctuations = false;
        BP_Fluctuation = 0;
        SP_Fluctuation = 0;
        BP_Mod = 1;
        SP_Mod = 1;
        Trade_Favorability = 0;
        is_weapon_in_stock = true;
        Equipment_Tier_Min = 1;
        Equipment_Tier_Max = 5;
        Restock_Time = 72;
        Global_Restock = false;
        Repair_Prices = 1;
        town = "Osbrook";
        location_town = "Osbrook";
        village_xy = [0, 0];
        gold = ds_map_find_value_ext(data, "bounty_shop_gold", 12000);
    }
    
    return true;
}
