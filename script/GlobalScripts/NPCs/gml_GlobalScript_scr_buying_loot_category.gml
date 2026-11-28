function scr_buying_loot_category()
{
    for (var i = 0; i < argument_count; i++)
    {
        var _category = argument[i];
        ds_list_add(buying_loot_category, _category, 0);
    }
}

function scr_item_category_get_priority(arg0)
{
    var _priority = 1;
    
    switch (arg0)
    {
        case "food":
            _priority = 6;
            break;
        
        case "medicine":
            _priority = 5;
            break;
        
        case "scroll":
            _priority = 9;
            break;
        
        case "material":
        case "herb":
        case "ingredient":
            arg0 = "material";
            _priority = 10;
            break;
        
        case "other":
        case "junk":
        case "bag":
            arg0 = "other";
            _priority = 12;
            break;
        
        case "weapon":
        case "ammo":
            arg0 = "weapon";
            _priority = 2;
            break;
        
        case "armor":
            arg0 = "armor";
            _priority = 3;
            break;
        
        case "gem":
        case "jewelry":
            arg0 = "jewelry";
            _priority = 4;
            break;
        
        case "trap":
        case "tool":
            arg0 = "tool";
            _priority = 7;
            break;
        
        case "potion":
            arg0 = "potion";
            _priority = 8;
            break;
        
        case "hide":
        case "valuable":
        case "commodity":
        case "comm_wheat":
        case "comm_ale":
        case "comm_wine":
        case "comm_cider":
        case "comm_coal":
        case "comm_timber":
        case "comm_salt":
        case "treasure":
            arg0 = "valuable";
            _priority = 11;
            break;
    }
    
    return _priority;
}
