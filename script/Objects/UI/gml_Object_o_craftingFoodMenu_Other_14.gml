var _object = __asset_get_index("o_inv_" + idName);
var _data = ds_map_find_value(global.recipes_food_data, idName);
var _char_num = 0;

if (_object)
{
    var _dish_id = -4;
    
    with (foodContainer)
        contentType = 377;
    
    scr_characterStatsUpdateAdd("cookedDishes", 1);
    scr_characterStatsCraftFood();
    
    with (scr_inventory_add_item(_object, id, -4, true, -4, false))
    {
        _dish_id = id;
        scr_inventory_add(other.id, id, [other.foodContainer]);
        i_index = 0;
        sh_diss = 200;
        ds_map_replace(data, "i_index", i_index);
        plate = -4;
        scr_consum_food_choose_plate();
    }
    
    with (foodContainer)
        contentType = 4100;
    
    var _size = array_length(item_array);
    var _item_array = [];
    array_copy(_item_array, 0, item_array, 0, _size);
    _char_num = 0;
    var _char_map = __dsDebuggerMapCreate();
    
    for (var i = 0; i < _size; i++)
    {
        with (_item_array[i])
        {
            if (object_is_ancestor(object_index, o_inv_additives))
            {
                switch (object_index)
                {
                    case o_inv_salt:
                        ds_map_accumulate(_char_map, "Spoiling_Duration", 100);
                        ds_map_accumulate(_char_map, "MoraleDiet", 1);
                        break;
                    
                    case o_inv_spice_skadia:
                        ds_map_accumulate(_char_map, "Immunity", 10);
                        ds_map_accumulate(_char_map, "MoraleDiet", 1);
                        break;
                    
                    case o_inv_spice_jibei:
                        ds_map_accumulate(_char_map, "SanitySituational", 10);
                        ds_map_accumulate(_char_map, "MoraleDiet", 4);
                        break;
                    
                    case o_inv_spice_nistra:
                        ds_map_accumulate(_char_map, "MoraleSituational", 10);
                        ds_map_accumulate(_char_map, "MoraleDiet", 2);
                        break;
                    
                    case o_inv_spice_sentia:
                        ds_map_accumulate(_char_map, "Food_Effects_Duration", 100);
                        ds_map_accumulate(_char_map, "MoraleDiet", 1);
                        break;
                    
                    case o_inv_butter:
                        ds_map_accumulate(_char_map, "Hunger_Resistance", 35);
                        ds_map_accumulate(_char_map, "MoraleDiet", 1);
                        break;
                }
            }
            else if (object_is_ancestor(object_index, o_inv_poison_mushroom))
            {
                var _effect_value = 25;
                
                if (string_count("stool", idName))
                    _effect_value = 100;
                
                if (string_count("flyagaric_fried", idName))
                    _effect_value = 3;
                
                ds_map_accumulate(_char_map, "Intoxication", _effect_value);
                ds_map_accumulate(_char_map, "Poisoning_Chance", _effect_value);
            }
            else
            {
                switch (object_index)
                {
                    case o_inv_sinewymeat:
                    case o_inv_sinewymeat_raw:
                    case o_inv_sinewymeat_salted:
                        ds_map_accumulate(_char_map, "MoraleDiet", -1);
                        break;
                    
                    case o_inv_tendermeat:
                    case o_inv_tendermeat_raw:
                    case o_inv_tendermeat_salted:
                        ds_map_accumulate(_char_map, "MoraleDiet", 1);
                        break;
                    
                    case o_inv_toughmeat:
                    case o_inv_toughmeat_raw:
                    case o_inv_toughmeat_salted:
                        ds_map_accumulate(_char_map, "Hunger", -10);
                        break;
                    
                    case o_inv_redfish:
                    case o_inv_redfish_raw:
                    case o_inv_redfish_salted:
                    case o_inv_redfishalt:
                    case o_inv_redfishalt_raw:
                    case o_inv_redfishalt_salted:
                        ds_map_accumulate(_char_map, "Hunger", -2);
                        ds_map_accumulate(_char_map, "Immunity", 1);
                        break;
                    
                    case o_inv_meat_fat:
                    case o_inv_meat_fat_raw:
                    case o_inv_meat_fat_salted:
                        ds_map_accumulate(_char_map, "Hunger", -12);
                        ds_map_accumulate(_char_map, "Fatigue", -3);
                        break;
                }
            }
            
            if (!is_pot)
            {
                if (new_item != -4)
                {
                    scr_inventory_change_item_same(new_item);
                }
                else if (have_pieces)
                {
                    charge--;
                    i_index = max_charge - charge;
                    ds_map_replace(data, "i_index", i_index);
                    
                    if (charge == 0)
                        scr_item_destroy();
                }
                else if (!__is_undefined(charge))
                {
                    charge--;
                    ds_map_replace(data, "charge", charge);
                    
                    if (charge <= 0)
                        scr_item_destroy();
                }
                else
                {
                    scr_item_destroy();
                }
            }
        }
    }
    
    with (_dish_id)
    {
        _size = ds_map_size(_char_map);
        var _key = ds_map_find_first(_char_map);
        
        for (var i = 0; i < _size; i++)
        {
            var _value = ds_map_find_value(_char_map, _key);
            _char_num = scr_consum_char_add(_key, _value, _char_num);
            _key = ds_map_find_next(_char_map, _key);
        }
    }
    
    _char_map = __dsDebuggerMapDestroy(_char_map);
    
    if (water_change)
    {
        with (o_inv_pot_water)
        {
            if (owner == other.id)
            {
                charge--;
                ds_map_replace(data, "charge", charge);
                
                if (charge == 0)
                    scr_inventory_change_item(dishes_object);
            }
        }
        
        with (o_inv_pot_milk)
        {
            if (owner == other.id)
            {
                charge--;
                ds_map_replace(data, "charge", charge);
                
                if (charge == 0)
                    scr_inventory_change_item(dishes_object);
            }
        }
    }
    
    if (cookEffectID != -4 && instance_exists(cookEffectID))
        instance_destroy(cookEffectID);
    
    cookEffectID = scr_guiCreateSimple(rightContainer, 9141, depth - 10, 73, 129);
    var _sanity = ds_map_find_value_ext(_data, "SANITY", 0);
    var _morale = ds_map_find_value_ext(_data, "MORALE", 0);
    _sanity = string_to_real(_sanity);
    _morale = string_to_real(_morale);
    
    if (scr_caravanPositionGetDistance() == 0)
    {
        if (scr_caravanUpgradeIsOpen("Pot"))
            scr_psy_cap_change("MoraleSituational", "MoraleCookMax", _morale, 10);
        
        if (scr_caravanUpgradeIsOpen("Spices"))
            scr_psy_cap_change("SanityLifestyle", "SanityCookMax", _sanity, 3);
    }
    
    scr_psy_cap_change("SanityLifestyle", "SanityCookMax", _sanity * scr_psy_get("LifestyleSanityCoef", false, 1), 3);
    scr_random_speech("player_cook");
}
else if (idName == "salting")
{
    scr_cook_ingredients_salting(true);
}
else
{
    scr_cookSimple();
}

audio_play_sound(snd_cooking, 1, 0);
foodSpriteIndex = -1;
event_inherited();
