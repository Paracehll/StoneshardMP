if (instance_exists(o_trade_inventory) && !__is_undefined(ds_map_find_value(data, "delivery_time")))
    can_pick = false;

var _duration = 1;
var _maxDuration = 1;

if (durability_change || inmouse || equipped || select)
{
    _duration = scr_inv_atr("Duration", 1);
    _maxDuration = scr_inv_atr("MaxDuration", 1);
}

if (durability_change && (object_index != o_inv_torch || ds_map_find_value(data, "is_execute")))
{
    var _max_index = sprite_get_number(s_index) - 1;
    var _frames_per_stage = (ds_map_find_value(data, "Metatype") == "Armor") ? 2 : 3;
    var _stage = 0;
    var _tier = _duration / _maxDuration;
    
    if (_tier > 0.5)
    {
        DurDecrease = 1;
    }
    else if (_tier > 0.25)
    {
        DurDecrease = 0.6;
        _stage = 1;
    }
    else
    {
        DurDecrease = 0.3;
        _stage = (_frames_per_stage > 2) ? 2 : 1;
    }
    
    i_index = (i_index_shift * _frames_per_stage) + _stage;
    i_index = min(i_index, _max_index);
    
    if (_duration > _maxDuration)
        scr_inv_atr_set("Duration", _maxDuration, true);
}

can_swap = -4;

if (!instance_exists(o_context_button))
{
    var _shine_value = 70;
    shine = lerp(shine, inmouse * _shine_value, 0.4);
    
    if (inmouse)
    {
        with (hoverComparisonID)
        {
            if (alarm[0] == -1 && keyboard_check_pressed(vk_alt))
            {
                var _comparison_id = scr_hoverWeaponGetComparisonID(other.id);
                
                if (_comparison_id != -4 && _comparison_id != owner)
                {
                    owner = _comparison_id;
                    contentRecreate = true;
                    scr_hoverTierUpdate(id, _comparison_id.Tier);
                }
            }
        }
        
        if (!equipped && !global.inv_select && instance_exists(owner) && instance_is(scr_inventory_get_right_current(), 4748))
        {
            var _slot = slot;
            var _shine = shine;
            
            with (o_inv_weapon_slot)
            {
                if (slot == _slot && !wound_block && !is_cursed)
                {
                    if (instance_exists(children) && children.equipped)
                    {
                        children.equipped_highlight_alpha = scr_convertToNewRange(_shine, 0, 0.2, 0, _shine_value);
                        children.equipped_highlight_index = 2;
                    }
                    else
                    {
                        subframe_alpha = scr_convertToNewRange(_shine, 0, 0.2, 0, _shine_value);
                        subframe_index = 2;
                    }
                }
            }
        }
    }
    
    if ((inmouse || equipped || select) && base_price != 0)
    {
        repair_cost = 0;
        var _is_trade = instance_exists(o_trade_inventory);
        var _durable_price = 1;
        var _category_price = 0;
        var _category_price_mod = 0;
        var _material_price = 0;
        var _material_price_mod = 0;
        var _item_SP_Mod = 0;
        var _item_BP = 0;
        var _item_BP_Mod = 0;
        var _consume_price_sell = 0;
        var _curse_price = 0;
        var _props_mod = 1;
        var _stack_mod = 1;
        
        if (can_stack)
            _stack_mod = stack;
        
        if (object_index == o_inv_slot || duration > 0)
        {
            if (price_durability_change)
            {
                var _delta_duration = _duration / _maxDuration;
                
                if (_delta_duration >= 0.75)
                    _durable_price = _delta_duration;
                else
                    _durable_price = power(_delta_duration, 1.3);
            }
            
            if (object_index == o_inv_slot)
            {
                var _quality = ds_map_find_value(data, "quality");
                
                if (_quality == UnknownEnum.Value_2)
                    _props_mod = 1.1;
                else if (_quality == UnknownEnum.Value_3)
                    _props_mod = 1.25;
            }
        }
        else if (max_charge > 1 && price_durability_change)
        {
            var _delta_charge = charge / max_charge;
            
            if (_delta_charge >= 0.75)
                _durable_price = _delta_charge;
            else
                _durable_price = power(_delta_charge, 1.3);
        }
        
        if (_is_trade)
        {
            var _owner = o_trade_inventory.owner;
            
            if (owner.object_index == o_trade_inventory)
            {
                _category_price_mod = scr_trade_category_SP_mod(_owner);
                _material_price_mod = scr_trade_material_SP_mod(_owner);
                _item_SP_Mod = scr_trade_items_SP_Mod(_owner);
                price = math_round(base_price * _stack_mod * (1 + _category_price_mod + _material_price_mod + _item_SP_Mod + _owner.SP_Fluctuation) * _owner.SP_Mod * (1 - _owner.Trade_Favorability) * _durable_price * _props_mod);
            }
            else
            {
                _category_price = scr_trade_category_BP(_owner);
                _material_price = scr_trade_material_BP(_owner);
                _category_price_mod = scr_trade_category_BP_mod(_owner);
                _material_price_mod = scr_trade_material_BP_mod(_owner);
                _item_BP = scr_trade_items_BP(_owner);
                _item_BP_Mod = scr_trade_items_BP_Mod(_owner);
                var _stolen_fine = 1;
                
                if (ds_map_find_value(data, "HasOwner") == UnknownEnum.Value_2 && !_owner.Stolen_Goods)
                    _stolen_fine = 0.9;
                
                price = math_round(base_price * _stolen_fine * _stack_mod * (_category_price + _material_price + _item_BP) * (1 + _category_price_mod + _material_price_mod + _item_BP_Mod + _owner.BP_Fluctuation) * _owner.BP_Mod * (1 + _owner.Trade_Favorability) * _durable_price * _props_mod);
            }
            
            if (instance_exists(_owner) && variable_instance_exists(_owner, "data") && ds_map_find_value_ext(_owner.data, "idName", "") == "bounty_shop_contract")
            {
                var _shop_multiplier = (owner.object_index == o_trade_inventory) ? _owner.bounty_shop_buy_multiplier : _owner.bounty_shop_sell_multiplier;
                price = max(1, math_round(base_price * _stack_mod * _shop_multiplier * _durable_price * _props_mod));
            }
            
            if (image_alpha == 1 && owner.object_index != o_trade_inventory)
            {
                if (instance_exists(o_skill_repair_item_master))
                    repair_cost = max(1, math_round((0.35 + (0.05 * Tier)) * (1 - (_duration / _maxDuration)) * base_price * o_trade_inventory.owner.Repair_Prices));
                else if (instance_exists(o_skill_ingenuity))
                    repair_cost = math_round(base_price * 0.1);
                else
                    repair_cost = 0;
            }
            else
            {
                repair_cost = 0;
            }
        }
        else
        {
            price = math_round(base_price * _durable_price * _stack_mod);
        }
    }
    else
    {
        price = base_price;
    }
}

gml_Script_scr_bounty_shop_update_special_price(id);
sh_diss /= 1.2;

enum UnknownEnum
{
    Value_2 = 2,
    Value_3
}
