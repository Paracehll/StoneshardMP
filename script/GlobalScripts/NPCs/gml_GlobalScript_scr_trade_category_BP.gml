function scr_trade_category_BP(arg0)
{
    var _price = 0;
    var _category = category;
    var _size = ds_list_size(category);
    
    with (arg0)
    {
        for (var i = 0; i < _size; i++)
        {
            switch (ds_list_find_value(_category, i))
            {
                case "food":
                    _price += Food_BP;
                    break;
                
                case "valuable":
                    _price += Valuable_BP;
                    break;
                
                case "alcohol":
                    _price += Alcohol_BP;
                    break;
                
                case "treatise":
                    _price += Treatise_BP;
                    break;
                
                case "medicine":
                    _price += Medicine_BP;
                    break;
                
                case "drug":
                    _price += Drug_BP;
                    break;
                
                case "scroll":
                    _price += Scroll_BP;
                    break;
                
                case "junk":
                    _price += Junk_BP;
                    break;
                
                case "ingredient":
                    _price += Ingredient_BP;
                    break;
                
                case "beverage":
                    _price += Beverage_BP;
                    break;
                
                case "commodity":
                    _price += Commodity_BP;
                    break;
                
                case "treasure":
                    _price += Treasure_BP;
                    break;
                
                case "book":
                    _price += Book_BP;
                    break;
                
                case "material":
                    _price += Material_BP;
                    break;
                
                case "weapon":
                    _price += Weapon_BP;
                    break;
                
                case "armor":
                    _price += Armor_BP;
                    break;
                
                case "jewelry":
                    _price += Jewelry_BP;
                    break;
                
                case "tool":
                    _price += Tool_BP;
                    break;
                
                case "bag":
                    _price += Bag_BP;
                    break;
                
                case "backpack":
                    _price += Backpack_BP;
                    break;
                
                case "additive":
                    _price += Additive_BP;
                    break;
                
                case "ammo":
                    _price += Ammo_BP;
                    break;
                
                case "herb":
                    _price += Herb_BP;
                    break;
                
                case "mushroom":
                    _price += Herb_BP;
                    break;
                
                case "schematic":
                    _price += Schematic_BP;
                    break;
                
                case "recipe":
                    _price += Recipe_BP;
                    break;
            }
        }
        
        if (ds_map_find_value(data, "is_cursed"))
            _price += Curse_BP;
    }
    
    return _price;
}

function scr_trade_category_BP_mod(arg0)
{
    var _price = 0;
    var _category = category;
    var _size = ds_list_size(category);
    
    with (arg0)
    {
        for (var i = 0; i < _size; i++)
        {
            switch (ds_list_find_value(_category, i))
            {
                case "food":
                    _price += (Food_BP_Mod + Food_Demand);
                    break;
                
                case "valuable":
                    _price += Valuable_BP_Mod;
                    break;
                
                case "alcohol":
                    _price += (Alcohol_BP_Mod + Alcohol_Demand);
                    break;
                
                case "medicine":
                    _price += (Medicine_BP_Mod + Medicine_Demand);
                    break;
                
                case "drug":
                    _price += Drug_BP_Mod;
                    break;
                
                case "ingredient":
                    _price += Ingredient_BP_Mod;
                    break;
                
                case "beverage":
                    _price += Beverage_BP_Mod;
                    break;
                
                case "commodity":
                    _price += Commodity_BP_Mod;
                    break;
                
                case "material":
                    _price += Material_BP_Mod;
                    break;
                
                case "weapon":
                    _price += (Weapon_BP_Mod + Weapon_Demand);
                    break;
                
                case "armor":
                    _price += (Armor_BP_Mod + Armor_Demand);
                    break;
                
                case "jewelry":
                    _price += Jewelry_BP_Mod;
                    break;
                
                case "herb":
                    _price += Herb_BP_Mod;
                    break;
                
                case "tool":
                    _price += (Tool_BP_Mod + Tool_Demand);
                    break;
            }
        }
        
        if (object_is_ancestor(other.object_index, o_inv_comm_parent))
        {
            switch (other.object_index)
            {
                case o_inv_comm_wheat:
                    _price += Wheat_Demand;
                    break;
                
                case o_inv_comm_salt:
                    _price += Salt_Demand;
                    break;
                
                case o_inv_comm_timber:
                    _price += Timber_Demand;
                    break;
                
                case o_inv_comm_coal:
                    _price += Coal_Demand;
                    break;
                
                case o_inv_comm_ale:
                    _price += Ale_Demand;
                    break;
                
                case o_inv_comm_wine:
                    _price += Wine_Demand;
                    break;
                
                case o_inv_comm_cider:
                    _price += Cider_Demand;
                    break;
            }
        }
    }
    
    return _price;
}

function scr_trade_category_SP_mod(arg0)
{
    var _price = 0;
    var _category = category;
    var _size = ds_list_size(category);
    
    with (arg0)
    {
        for (var i = 0; i < _size; i++)
        {
            switch (ds_list_find_value(_category, i))
            {
                case "food":
                    _price += (Food_SP_Mod + Food_Supply);
                    break;
                
                case "valuable":
                    _price += Valuable_SP_Mod;
                    break;
                
                case "alcohol":
                    _price += (Alcohol_SP_Mod + Alcohol_Supply);
                    break;
                
                case "medicine":
                    _price += (Medicine_SP_Mod + Medicine_Supply);
                    break;
                
                case "drug":
                    _price += Drug_SP_Mod;
                    break;
                
                case "ingredient":
                    _price += Treatise_SP_Mod;
                    break;
                
                case "beverage":
                    _price += Beverage_SP_Mod;
                    break;
                
                case "commodity":
                    _price += Commodity_SP_Mod;
                    break;
                
                case "material":
                    _price += Material_SP_Mod;
                    break;
                
                case "weapon":
                    _price += (Weapon_SP_Mod + Weapon_Supply);
                    break;
                
                case "armor":
                    _price += (Armor_SP_Mod + Armor_Supply);
                    break;
                
                case "jewelry":
                    _price += Jewelry_SP_Mod;
                    break;
                
                case "tool":
                    _price += (Tool_SP_Mod + Tool_Supply);
                    break;
                
                case "ammo":
                    _price += Ammo_SP_Mod;
                    break;
            }
        }
        
        if (object_is_ancestor(other.object_index, o_inv_comm_parent))
        {
            switch (other.object_index)
            {
                case o_inv_comm_wheat:
                    _price += Wheat_Supply;
                    break;
                
                case o_inv_comm_salt:
                    _price += Salt_Supply;
                    break;
                
                case o_inv_comm_timber:
                    _price += Timber_Supply;
                    break;
                
                case o_inv_comm_coal:
                    _price += Coal_Supply;
                    break;
                
                case o_inv_comm_ale:
                    _price += Ale_Supply;
                    break;
                
                case o_inv_comm_wine:
                    _price += Wine_Supply;
                    break;
                
                case o_inv_comm_cider:
                    _price += Cider_Supply;
                    break;
            }
        }
    }
    
    return _price;
}
