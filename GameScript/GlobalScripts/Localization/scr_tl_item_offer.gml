function scr_tl_item_offer(arg0, arg1)
{
    var model = arg0;
    var tagsPre = arg1;
    
    if (!is_array(model) || array_length(model) < 19)
        return -1;
    
    if (base_price == 0 || !is_real(data) || !ds_exists(data, ds_type_map))
        return -1;
    
    if (!ds_map_find_value_ext(data, "identified", true))
        return -1;
    
    var cursed = ds_map_find_value_ext(data, "is_cursed", false);
    
    if (cursed && !scr_tl_at(model, 12, false))
        return -1;
    
    var stolen = ds_map_find_value_ext(data, "HasOwner", 0) == 2;
    
    if (stolen && !scr_tl_at(model, 13, false))
    {
        var stolenTown = ds_map_find_value_ext(data, "Town", "");
        
        if (stolenTown == scr_tl_at(model, 17, "") || stolenTown == scr_tl_at(model, 18, ""))
            return -1;
    }
    
    var mat = variable_instance_exists(id, "Material") ? string(Material) : "";
    var tier = (variable_instance_exists(id, "Tier") && is_real(Tier)) ? Tier : 0;
    var catList = variable_instance_exists(id, "category") ? category : -1;
    
    if (!is_real(catList) || catList < 0 || !ds_exists(catList, ds_type_list))
        return -1;
    
    var catSize = ds_list_size(catList);
    var isConsum = object_is_ancestor(object_index, o_inv_consum);
    var durOk = ds_map_find_value_ext(data, "Duration", 0) >= ((ds_map_find_value_ext(data, "MaxDuration", 0) * scr_tl_at(model, 14, 50)) / 100);
    var eligible = false;
    var objs = scr_tl_at(model, 3, " ");
    
    if (is_string(objs) && string_pos(" " + object_get_name(object_index) + " ", objs) > 0)
    {
        eligible = durOk;
    }
    else
    {
        var buyTier = scr_tl_at(model, 15, 0);
        var buyQuality = scr_tl_at(model, 16, "");
        
        if (!(buyTier == 0 || isConsum || buyTier <= tier))
            return -1;
        
        if (!(buyQuality == "" || isConsum || buyQuality == ds_map_find_value_ext(data, "quality", -1)))
            return -1;
        
        var buyTags = string(scr_tl_at(model, 2, ""));
        
        if (buyTags != "" && buyTags != "all")
        {
            var tagList = is_array(tagsPre) ? tagsPre : scr_tl_item_tags();
            
            if (!scr_weapon_tags_compare(tagList, buyTags))
                return -1;
        }
        
        var traderCats = scr_tl_at(model, 19, -1);
        
        if (!is_array(traderCats))
            traderCats = string_split_custom(string(scr_tl_at(model, 0, " ")), " ");
        
        var traderCatCount = array_length(traderCats);
        var matched = false;
        
        for (var tc = 0; tc < traderCatCount && !matched; tc++)
        {
            var tCat = traderCats[tc];
            
            if (tCat == "" || ds_list_find_index(catList, tCat) < 0)
                continue;
            
            matched = true;
            
            if (tCat == "food" || tCat == "beverage" || tCat == "alcohol" || tCat == "medicine")
            {
                eligible = true;
            }
            else
            {
                var mats = string(scr_tl_at(model, 1, " "));
                var matOk = string_replace_all(mats, " ", "") == "" || string_pos(" " + mat + " ", mats) > 0;
                eligible = matOk && durOk;
            }
        }
    }
    
    if (!eligible)
        return -1;
    
    var catNames = scr_tl_at(model, 4, []);
    var catBPs = scr_tl_at(model, 5, []);
    var catMods = scr_tl_at(model, 6, []);
    var catNameCount = array_length(catNames);
    var bp = 0;
    var bpMod = 0;
    
    for (var c = 0; c < catSize; c++)
    {
        var ic = ds_list_find_value(catList, c);
        
        for (var k = 0; k < catNameCount; k++)
        {
            if (catNames[k] == ic)
            {
                bp += scr_tl_at(catBPs, k, 0);
                bpMod += scr_tl_at(catMods, k, 0);
                break;
            }
        }
    }
    
    if (cursed)
        bp += scr_tl_at(model, 11, 0.15);
    
    var matNames = ["gold", "silver", "metal", "leather", "cloth", "wood", "gem"];
    
    for (var mi = 0; mi < 7; mi++)
    {
        if (matNames[mi] == mat)
        {
            bp += scr_tl_at(scr_tl_at(model, 7, []), mi, 0);
            bpMod += scr_tl_at(scr_tl_at(model, 8, []), mi, 0);
        }
    }
    
    var stackMod = 1;
    
    if (can_stack)
        stackMod = stack;
    
    var durable = 1;
    var propsMod = 1;
    
    if (object_index == o_inv_slot || duration > 0)
    {
        if (price_durability_change)
        {
            var maxDur = scr_inv_atr("MaxDuration", 1);
            var durShare = (maxDur > 0) ? (scr_inv_atr("Duration", 1) / maxDur) : 1;
            durable = (durShare >= 0.75) ? durShare : power(durShare, 1.3);
        }
        
        if (object_index == o_inv_slot)
        {
            var quality = ds_map_find_value_ext(data, "quality", 0);
            
            if (quality == 2)
                propsMod = 1.1;
            else if (quality == 3)
                propsMod = 1.25;
        }
    }
    else if (max_charge > 1 && price_durability_change)
    {
        var chargeShare = charge / max_charge;
        durable = (chargeShare >= 0.75) ? chargeShare : power(chargeShare, 1.3);
    }
    
    var stolenFine = (stolen && !scr_tl_at(model, 13, false)) ? 0.9 : 1;
    return round(base_price * stolenFine * stackMod * bp * (1 + bpMod + scr_tl_at(model, 9, 0)) * scr_tl_at(model, 10, 1) * durable * propsMod);
}
