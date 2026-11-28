function scr_trade_parametrs_update()
{
    var _villageX = village_xy[0];
    var _villageY = village_xy[1];
    
    if (_villageX == 0 && _villageY == 0)
    {
        _villageX = global.osbrook_x;
        _villageY = global.osbrook_y;
    }
    
    var _economic_data = scr_globaltile_get("economic_data", _villageX, _villageY);
    
    if (ds_exists(_economic_data, ds_type_map))
    {
        var _supply_demand_data = ds_map_find_value(_economic_data, "supply_demand_data");
        var _supply_demand_data_size = ds_map_size(_supply_demand_data);
        
        if (Price_Fluctuations)
        {
            BP_Fluctuation = ds_map_find_value_ext(_economic_data, "BP_Fluctuation", 0);
            SP_Fluctuation = ds_map_find_value_ext(_economic_data, "SP_Fluctuation", 0);
        }
        
        var _category = ds_map_find_first(_supply_demand_data);
        
        for (var i = 0; i < _supply_demand_data_size; i++)
        {
            var _category_value = ds_map_find_value_ext(_supply_demand_data, _category, 0);
            
            if (is_nan(_category_value))
                _category_value = 0;
            
            variable_instance_set(id, _category, _category_value);
            _category = ds_map_find_next(_supply_demand_data, _category);
        }
    }
    
    var _caravanUpgradeTradeIsOpen = scr_caravanUpgradeIsOpen("Trade");
    Stock_Size_Location = scr_globaltile_modifier_get("Stock_Size", _villageX, _villageY) + (0.1 * _caravanUpgradeTradeIsOpen);
    Stock_Size_Quest = scr_npc_get_global_info("bonus_stock_size");
    Stock_Size = random_range(Stock_Size_Base[0], Stock_Size_Base[1]) + Stock_Size_Location + Stock_Size_Quest;
    Equipment_Tier_Location = scr_globaltile_modifier_get("Equipment_Tier", _villageX, _villageY);
    Equipment_Tier_Quest = scr_npc_get_global_info("bonus_equipment_tier");
    Equipment_Tier_Max = min(5, Equipment_Tier_Max_Base + Equipment_Tier_Location + Equipment_Tier_Quest);
    var _trade_favorability_perk = 0;
    var _repair_price_perk = 0;
    
    if (is_follower)
    {
        var _loyalty = scr_caravanFollowerLoyaltyGet(object_get_name(object_index));
        var _loyalty_bonus_tiers = [50, 75, 100];
        var _trade_favorability_bonus = [0.05, 0.05, 0.1];
        var _repair_discount = [-0.1, 0, -0.1];
        var _length = array_length(_loyalty_bonus_tiers);
        
        for (var i = 0; i < _length; i++)
        {
            if (_loyalty >= _loyalty_bonus_tiers[i])
            {
                _trade_favorability_perk += _trade_favorability_bonus[i];
                _repair_price_perk += _repair_discount[i];
            }
        }
    }
    
    Trade_Favorability_Location = scr_globaltile_modifier_get("Trade_Favorability", _villageX, _villageY);
    Trade_Favorability = Trade_Favorability_Base + Trade_Favorability_Location + _trade_favorability_perk + o_player.Trade_Favorability;
    Gold_Amount_Location = scr_globaltile_modifier_get("Gold_Amount", _villageX, _villageY, 0);
    Gold_Amount = irandom_range(Gold_Amount_Base[0], Gold_Amount_Base[1]) * (1 + (Gold_Amount_Location / 100));
    BP_Mod_Quest = scr_npc_get_global_info("bonus_buying_price");
    BP_Mod = Buying_Prices + BP_Mod_Quest;
    SP_Mod_Quest = scr_npc_get_global_info("bonus_selling_price");
    SP_Mod = Selling_Prices + SP_Mod_Quest;
    Repair_Prices_Mod = scr_npc_get_global_info("bonus_repair_price");
    Repair_Prices = Repair_Prices_Base + Repair_Prices_Mod + _repair_price_perk;
    
    if (!variable_instance_exists(id, "Alcohol_BP_Mod_Base"))
    {
        Alcohol_BP_Mod_Base = Alcohol_BP_Mod;
        Alcohol_SP_Mod_Base = Alcohol_SP_Mod;
        Medicine_BP_Mod_Base = Medicine_BP_Mod;
        Medicine_SP_Mod_Base = Medicine_SP_Mod;
        Food_BP_Mod_Base = Food_BP_Mod;
        Food_SP_Mod_Base = Food_SP_Mod;
        Herb_BP_Mod_Base = Herb_BP_Mod;
        Commodity_SP_Mod_Base = Commodity_SP_Mod;
        Commodity_BP_Mod_Base = Commodity_BP_Mod;
        Valuable_BP_Mod_Base = Valuable_BP_Mod;
        Ingredient_BP_Mod_Base = Ingredient_BP_Mod;
    }
    
    Alcohol_BP_Location_Mod = scr_globaltile_modifier_get("Alcohol_BP_Mod", _villageX, _villageY);
    Alcohol_BP_Mod = Alcohol_BP_Mod_Base + Alcohol_BP_Location_Mod;
    Alcohol_SP_Location_Mod = scr_globaltile_modifier_get("Alcohol_SP_Mod", _villageX, _villageY);
    Alcohol_SP_Mod = Alcohol_SP_Mod_Base + Alcohol_SP_Location_Mod;
    Medicine_BP_Location_Mod = scr_globaltile_modifier_get("Medicine_BP_Mod", _villageX, _villageY);
    Medicine_BP_Mod = Medicine_BP_Mod_Base + Medicine_BP_Location_Mod;
    Medicine_SP_Location_Mod = scr_globaltile_modifier_get("Medicine_SP_Mod", _villageX, _villageY);
    Medicine_SP_Mod = Medicine_SP_Mod_Base + Medicine_SP_Location_Mod;
    Food_BP_Location_Mod = scr_globaltile_modifier_get("Food_BP_Mod", _villageX, _villageY);
    Food_BP_Mod = Food_BP_Mod_Base + Food_BP_Location_Mod;
    Food_SP_Location_Mod = scr_globaltile_modifier_get("Food_SP_Mod", _villageX, _villageY);
    Food_SP_Mod = Food_SP_Mod_Base + Food_SP_Location_Mod;
    Herb_BP_Location_Mod = scr_globaltile_modifier_get("Herb_BP_Mod", _villageX, _villageY);
    Herb_BP_Mod = Herb_BP_Mod_Base + Herb_BP_Location_Mod;
    Commodity_SP_Location_Mod = scr_globaltile_modifier_get("Commodity_SP_Mod", _villageX, _villageY);
    Commodity_SP_Mod = Commodity_SP_Mod_Base + Commodity_SP_Location_Mod;
    Commodity_BP_Location_Mod = scr_globaltile_modifier_get("Commodity_BP_Mod", _villageX, _villageY) + (_caravanUpgradeTradeIsOpen * 0.1);
    Commodity_BP_Mod = Commodity_BP_Mod_Base + Commodity_BP_Location_Mod;
    Valuable_BP_Location_Mod = scr_globaltile_modifier_get("Valuable_BP_Mod", _villageX, _villageY);
    Valuable_BP_Mod = Valuable_BP_Mod_Base + Valuable_BP_Location_Mod;
    Ingredient_BP_Location_Mod = scr_globaltile_modifier_get("Ingredient_BP_Mod", _villageX, _villageY);
    Ingredient_BP_Mod = Ingredient_BP_Mod_Base + Ingredient_BP_Location_Mod;
}
