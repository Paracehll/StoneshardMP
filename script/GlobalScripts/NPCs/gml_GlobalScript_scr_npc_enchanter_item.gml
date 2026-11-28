function scr_dialogue_lowcrey_get_itemtable()
{
    var _items = ["Phylactery Talisman", "Occult Cloak", 5139, "Necromancer Staff", "Vampiric Staff", 4664, "Witch Hat", "Witch Staff"];
    
    if (!scr_dialogue_complete("lowcreyLootMorion01pc"))
        array_push(_items, 9358);
    
    return _items;
}

function scr_dialogue_lowcrey_has_items()
{
    var _loot = scr_dialogue_lowcrey_get_itemtable();
    var _count = array_length(_loot);
    
    for (var i = 0; i < _count; i++)
    {
        if (scr_instance_exists_item(_loot[i]))
            return true;
    }
    
    return false;
}

function scr_npc_enchanter_item(arg0)
{
    var _asset = __asset_get_index(arg0);
    
    if (_asset)
        arg0 = _asset;
    
    if (scr_instance_exists_item(arg0))
        return true;
    
    return false;
}

function scr_dialogue_lowcreyWho01pc()
{
    if (!scr_dialogue_complete("lowcreyWho01pc") && scr_atr("nameKey") != "Jonna")
        return true;
    
    return false;
}

function scr_npc_enchanter_item_reward(arg0)
{
    var _asset = __asset_get_index(arg0);
    var _check_target_item = "";
    
    if (_asset)
        arg0 = _asset;
    
    var _reputation = 1;
    var _gold = 1;
    
    switch (arg0)
    {
        case "Phylactery Talisman":
            _reputation = 300;
            _gold = 500;
            _check_target_item = "neck15";
            break;
        
        case 5139:
            _reputation = 100;
            _gold = 250;
            _check_target_item = "contract_grimoir";
            break;
        
        case "Pagan Pendant":
            _reputation = 400;
            _gold = 1000;
            _check_target_item = "neck29";
            break;
        
        case 4664:
            _reputation = 50;
            _gold = 250;
            _check_target_item = "chronicle";
            break;
        
        case "Occult Cloak":
            _reputation = 500;
            _gold = 1500;
            break;
        
        case "Necromancer Staff":
            _reputation = 300;
            _gold = 1000;
            break;
        
        case "Vampiric Staff":
            _reputation = 500;
            _gold = 2000;
            break;
        
        case "Witch Staff":
            _reputation = 200;
            _gold = 500;
            break;
        
        case "Witch Hat":
            _reputation = 200;
            _gold = 400;
            break;
        
        case 9358:
            _reputation = 25;
            _gold = 150;
            break;
    }
    
    if (_check_target_item != "")
    {
        var _contract_map = scr_contract_find_map_by_target(_check_target_item);
        
        if (_contract_map != -4)
        {
            scr_contract_delete(_contract_map, false);
            scr_steam_achivment("Handle_With_Care");
        }
    }
    
    scr_dialogue_complete("__blacktablet_soldanyitemstolowcrey_flag", true);
    scr_delete_item(arg0);
    
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
    {
        if (_gold < 300)
        {
            scr_inventory_add_item(4776, id, _gold);
        }
        else
        {
            with (scr_inventory_add_item(4774))
                scr_container_add_gold(_gold);
        }
    }
    
    var _town = scr_glmap_getLocation("RottenWillow");
    var _town_x = _town.x;
    var _town_y = _town.y;
    _reputation = scr_globaltile_reputation_calc(_reputation);
    scr_globaltile_reputation_update(_reputation, _town_x, _town_y);
    scr_globaltile_reputation_log(scr_settlementReputationLogCreate("dialogue", _reputation), _town_x, _town_y);
}
