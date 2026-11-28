function detailed_items_get_value_info(arg0)
{
    var _item = arg0;
    
    if (!instance_exists(_item))
        return "";
    
    var _objIndex = _item.object_index;
    var _idName = "";
    
    if (_item.object_index == o_inv_slot)
    {
        if (variable_instance_exists(_item, "loot_object") && _item.loot_object != -4)
            _objIndex = _item.loot_object;
        
        if (variable_instance_exists(_item, "data") && ds_exists(_item.data, ds_type_map))
            _idName = ds_map_find_value_ext(_item.data, "idName", "");
    }
    else if (variable_instance_exists(_item, "idName") && is_string(_item.idName))
    {
        _idName = _item.idName;
    }
    
    var _objName = (is_numeric(_objIndex) && object_exists(_objIndex)) ? object_get_name(_objIndex) : "";
    
    if (_idName != "")
        _objName = _objName + " " + _idName;
    
    if (string_count("o_inv_gold", _objName) > 0 || string_count("moneybag", _objName) > 0)
        return "";
    
    var _basePrice = variable_instance_exists(_item, "base_price") ? _item.base_price : 0;
    
    if (_basePrice <= 0)
        return "";
    
    var _duration = 1;
    var _maxDuration = 1;
    
    if (variable_instance_exists(_item, "data") && ds_exists(_item.data, ds_type_map))
    {
        _duration = ds_map_find_value_ext(_item.data, "Duration", 1);
        _maxDuration = ds_map_find_value_ext(_item.data, "MaxDuration", 1);
    }
    
    var _durablePrice = 1;
    var _priceDurChange = variable_instance_exists(_item, "price_durability_change") ? _item.price_durability_change : true;
    
    if (_priceDurChange && _maxDuration > 0 && _duration < _maxDuration)
    {
        var _delta = _duration / _maxDuration;
        
        if (_delta >= 0.75)
            _durablePrice = _delta;
        else
            _durablePrice = power(max(0, _delta), 1.3);
    }
    else if (_priceDurChange && variable_instance_exists(_item, "max_charge") && _item.max_charge > 1)
    {
        var _charge = variable_instance_exists(_item, "charge") ? _item.charge : 1;
        var _delta = _charge / _item.max_charge;
        
        if (_delta >= 0.75)
            _durablePrice = _delta;
        else
            _durablePrice = power(max(0, _delta), 1.3);
    }
    
    var _propsMod = 1;
    
    if (variable_instance_exists(_item, "data") && ds_exists(_item.data, ds_type_map))
    {
        var _quality = ds_map_find_value(_item.data, "quality");
        
        if (_quality == UnknownEnum.Value_2)
            _propsMod = 1.1;
        else if (_quality == UnknownEnum.Value_3)
            _propsMod = 1.25;
    }
    
    var _stackMod = 1;
    
    if (variable_instance_exists(_item, "can_stack") && _item.can_stack && variable_instance_exists(_item, "stack") && _item.stack > 1)
        _stackMod = _item.stack;
    
    var _effectiveBase = _basePrice * _durablePrice * _propsMod * _stackMod;
    var _cellsX = 1;
    var _cellsY = 1;
    
    if (variable_instance_exists(_item, "s_index") && sprite_exists(_item.s_index))
    {
        _cellsX = max(1, sprite_get_width(_item.s_index) div 27);
        _cellsY = max(1, sprite_get_height(_item.s_index) div 27);
    }
    else if (sprite_exists(_item.sprite_index))
    {
        _cellsX = max(1, sprite_get_width(_item.sprite_index) div 27);
        _cellsY = max(1, sprite_get_height(_item.sprite_index) div 27);
    }
    
    var _slots = max(1, _cellsX * _cellsY);
    var _isJewelry = false;
    var _isValuable = false;
    var _isHerb = false;
    var _isMedicine = false;
    var _isPotion = false;
    var _isTreatise = false;
    var _isWeapon = false;
    var _isArmor = false;
    var _isTool = false;
    var _isFood = false;
    var _isMeat = false;
    var _isAlcohol = false;
    var _isCommodity = false;
    var _isStolen = false;
    
    if (variable_instance_exists(_item, "data") && ds_exists(_item.data, ds_type_map))
    {
        if (ds_map_find_value(_item.data, "HasOwner") == UnknownEnum.Value_2)
            _isStolen = true;
    }
    
    if (variable_instance_exists(_item, "category") && ds_exists(_item.category, ds_type_list))
    {
        var _sz = ds_list_size(_item.category);
        
        for (var _c = 0; _c < _sz; _c++)
        {
            var _cat = string(ds_list_find_value(_item.category, _c));
            
            if (_cat == "jewelry" || _cat == "gem")
                _isJewelry = true;
            else if (_cat == "valuable" || _cat == "treasure")
                _isValuable = true;
            else if (_cat == "herb" || _cat == "mushroom" || _cat == "ingredient")
                _isHerb = true;
            else if (_cat == "medicine" || _cat == "drug")
                _isMedicine = true;
            else if (_cat == "potion")
                _isPotion = true;
            else if (_cat == "treatise" || _cat == "book" || _cat == "scroll" || _cat == "schematic" || _cat == "recipe")
                _isTreatise = true;
            else if (_cat == "weapon" || _cat == "ammo")
                _isWeapon = true;
            else if (_cat == "armor" || _cat == "backpack" || _cat == "bag")
                _isArmor = true;
            else if (_cat == "tool" || _cat == "trap")
                _isTool = true;
            else if (_cat == "meat" || _cat == "fish")
                _isMeat = true;
            else if (_cat == "food" || _cat == "beverage")
                _isFood = true;
            else if (_cat == "alcohol")
                _isAlcohol = true;
            else if (_cat == "commodity" || string_copy(_cat, 1, 5) == "comm_")
                _isCommodity = true;
        }
    }
    
    var _mat = variable_instance_exists(_item, "Material") ? string(_item.Material) : "";
    var _type = variable_instance_exists(_item, "type") ? string(_item.type) : "";
    var _meta = variable_instance_exists(_item, "metatype") ? string(_item.metatype) : "";
    var _coef = 0.25;
    var _buyerKey = "buyer_general";
    
    if (_isStolen)
    {
        _coef = 0.4;
        _buyerKey = "buyer_fence";
    }
    else if (_isJewelry || _mat == "gem" || _mat == "gold" || _mat == "silver")
    {
        _coef = 0.65;
        _buyerKey = "buyer_jeweler";
    }
    else if (_isValuable)
    {
        _coef = 0.6;
        _buyerKey = "buyer_jeweler";
    }
    else if (_isHerb || _isPotion || _isMedicine || _objName == "o_inv_bottle")
    {
        _coef = 0.5;
        _buyerKey = "buyer_alchemist";
    }
    else if (_isTreatise)
    {
        _coef = 0.35;
        _buyerKey = "buyer_hierophant";
    }
    else if (_isMeat)
    {
        _coef = 0.35;
        _buyerKey = "buyer_butcher";
    }
    else if (_isAlcohol)
    {
        _coef = 0.45;
        _buyerKey = "buyer_innkeeper";
    }
    else if (_isFood)
    {
        _coef = 0.35;
        _buyerKey = "buyer_innkeeper";
    }
    else if (_isWeapon)
    {
        if (_mat == "wood" || string_count("bow", _type) > 0 || string_count("staff", _type) > 0 || string_count("shield", _type) > 0)
        {
            _coef = 0.4;
            _buyerKey = "buyer_carpenter";
        }
        else
        {
            _coef = 0.42;
            _buyerKey = "buyer_blacksmith";
        }
    }
    else if (_isArmor)
    {
        if (_mat == "leather" || _mat == "cloth" || _meta == "CLOTHES" || string_count("cloak", _type) > 0 || string_count("belt", _type) > 0 || string_count("pelt", _objName) > 0 || string_count("hide", _objName) > 0)
        {
            _coef = 0.42;
            _buyerKey = "buyer_tailor";
        }
        else
        {
            _coef = 0.42;
            _buyerKey = "buyer_blacksmith";
        }
    }
    else if (_isTool)
    {
        if (_mat == "wood")
        {
            _coef = 0.35;
            _buyerKey = "buyer_carpenter";
        }
        else
        {
            _coef = 0.35;
            _buyerKey = "buyer_blacksmith";
        }
    }
    else if (_isCommodity)
    {
        _coef = 1.15;
        _buyerKey = "buyer_general";
    }
    else if (string_count("pelt", _objName) > 0 || string_count("hide", _objName) > 0 || string_count("fur", _objName) > 0)
    {
        _coef = 0.45;
        _buyerKey = "buyer_tailor";
    }
    
    var _maxPrice = max(1, round(_effectiveBase * _coef));
    var _perSlot = max(1, round(_maxPrice / _slots));
    var _valHeader = gml_Script_detailed_items_text("value_header");
    var _maxSellLabel = gml_Script_detailed_items_text("max_sell");
    var _perSlotLabel = gml_Script_detailed_items_text("per_slot");
    var _bestBuyerLabel = gml_Script_detailed_items_text("best_buyer");
    var _slotsLabel = gml_Script_detailed_items_text("slots");
    var _buyerName = gml_Script_detailed_items_get_buyer_text(_buyerKey);
    var _res = "[" + _valHeader + "]: " + _maxSellLabel + " " + string(_maxPrice);
    
    if (_slots > 1)
        _res += (" (" + _perSlotLabel + " " + string(_perSlot) + ", " + string(_slots) + _slotsLabel + ")");
    else
        _res += (" (" + _perSlotLabel + " " + string(_perSlot) + ")");
    
    _res += ("\n" + _bestBuyerLabel + ": " + _buyerName);
    return _res;
}

enum UnknownEnum
{
    Value_2 = 2,
    Value_3
}
