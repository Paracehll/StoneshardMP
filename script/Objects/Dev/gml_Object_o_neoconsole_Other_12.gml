exit;
autocomplete_groups = {};
self.__create_default_hints();
var _object_ids = [];
var _consum_ids = [];
var _buff_ids = [];
var _unit_ids = [];
var _perk_ids = [];
var _follower_ids = [];
var _situation_names = [];

var FOREACH = function(arg0, arg1, arg2 = 0)
{
    array_foreach(arg0, arg1, arg2, array_length(arg0));
};

for (i = 0; object_exists(i); i++)
{
    array_push(_object_ids, i);
    
    if (sprite_exists(object_get_sprite(i)))
    {
        if (object_is_ancestor(i, o_inv_consum))
            array_push(_consum_ids, i);
        else if (object_is_ancestor(i, o_npc_caravan_follower))
            array_push(_follower_ids, i);
        else if (object_is_ancestor(i, o_unit) && !object_is(i, 5376))
            array_push(_unit_ids, i);
        else if (object_is_ancestor(i, o_perks))
            array_push(_perk_ids, i);
        else if (object_is_ancestor(i, c_buff))
            array_push(_buff_ids, i);
    }
}

for (i = 0; sprite_exists(i); i++)
{
    var _name = sprite_get_name(i);
    
    if (string_starts_with(_name, "s_journal_situation_"))
    {
        if (i != 15646 && i != 12504)
            array_push(_situation_names, string_delete(_name, 1, 20));
    }
}

GroupBegin("inventory_slot");
AddHintString("sword", "axe", "mace", "dagger", "gsword", "bow", "bow", "crossbow", "staff", "spear", "head", "chest", "arms", "shield", "legs", "waist", "ring", "amulet", "back");
GroupEnd();
GroupBegin("settlements");
AddHintString("Osbrook", "Mannshire", "Denbrie", "Brynn", "RottenWillow");
GroupEnd();
GroupBegin("weather_mode");
AddHintString("rain", "fog", "info", "clear");
GroupEnd();
GroupBegin("rep_settlements");
AddHintString("all", "Osbrook", "Mannshire", "Denbrie", "Brynn", "RottenWillow");
GroupEnd();
GroupBegin("save_modes");
AddHint("Sleep", 0, 6445);
AddHint("Autosave", 1, 7093, 12);
AddHint("Exit", 2, 2145);
GroupEnd();
GroupBegin("biomes");
AddHintString("N/A", "Steppe", "Pine");
GroupEnd();
GroupBegin("psy_key");
AddHintString("SanitySituational", "SanityRest", "SanityLifestyle", "MoraleSituational", "MoraleDiet", "MoraleRest", "TrigNoEnemies", "TrigLowHP", "TrigHighHP");
GroupEnd();
GroupBegin("buffs");
FOREACH(_buff_ids, function(arg0)
{
    var _name = object_get_name(arg0);
    
    if (string_starts_with(_name, "o_b_") || string_starts_with(_name, "o_db_"))
    {
        _name = string_delete(_name, 1, 2);
        AddHint(_name, _name, object_get_sprite(arg0));
    }
});
GroupEnd();
GroupBegin("droppable_items");
FOREACH(_consum_ids, function(arg0)
{
    var _name = string_delete(object_get_name(arg0), 1, 6);
    AddHint(_name, _name, object_get_sprite(arg0));
});
var _map = global.weapons_asset_data;
var _key = ds_map_find_first(_map);

while (!__is_undefined(ds_map_find_value(_map, _key)))
{
    var _sprite = scr_item_get_asset(_key, "inv_sprite");
    var _name = string_replace_all(_key, " ", "_");
    AddHint(_name, _name, _sprite);
    _key = ds_map_find_next(_map, _key);
}

GroupEnd();
GroupBegin("spawnable_mobs");
var _size = array_length(_unit_ids);
var i = _size - 1;

while (i >= 0)
{
    var _object_index = _unit_ids[i];
    var _name = object_get_name(_object_index);
    
    if (string_starts_with(_name, "o_"))
        _name = string_delete(_name, 1, 2);
    
    AddHint(_name, _name, object_get_sprite(_object_index), 0, true);
    i--;
}

GroupEnd();
GroupBegin("boost_attributes");
_map = global.attribute;
_key = ds_map_find_first(_map);

while (!__is_undefined(ds_map_find_value(_map, _key)))
{
    if (string_length(_key))
        AddHint(_key, _key, 6821);
    
    _key = ds_map_find_next(_map, _key);
}

GroupEnd();
GroupBegin("basic_attributes");
AddHintString("strength", "agility", "perception", "vitality", "willpower");
GroupEnd();
GroupBegin("caravan_followers");
FOREACH(_follower_ids, function(arg0)
{
    var _name = object_get_name(arg0);
    var _sprite = object_get_sprite(arg0);
    var _follower_name = string_replace(string_delete(_name, 1, 6), "_caravan", "");
    var _first_char = string_char_at(_follower_name, 1);
    _sprite = object_get_sprite(arg0);
    _follower_name = string_replace(_follower_name, _first_char, string_upper(_first_char));
    var _portrait_sprite = __asset_get_index("s_npc_" + _follower_name + "_P");
    
    if (_follower_name == "Darrel")
        _sprite = 4484;
    else if (sprite_exists(_portrait_sprite))
        _sprite = _portrait_sprite;
    
    AddHint(_follower_name, _name, _sprite);
});
GroupEnd();
GroupBegin("caravan_upgrades");
AddHintString("all");
var _list = array_concat(scr_caravanUpgradesBranchGet("Cooking"), scr_caravanUpgradesBranchGet("Resting"), scr_caravanUpgradesBranchGet("Logistics"), scr_caravanUpgradesBranchGet("Communications"));
var _count = array_length(_list);

for (i = 0; i < _count; i++)
{
    var _upgrade = string(_list[i]);
    var _sprite = __asset_get_index("s_caravanUpgrade_" + _upgrade);
    
    if (_upgrade != "undefined")
        AddHint(_upgrade, _upgrade, _sprite);
}

GroupEnd();
GroupBegin("dialogue_reset_option");
AddHintString("all");
var _keys = variable_struct_get_names(global.__dialogue_flow_data);
_count = array_length(_keys);
i = _count - 1;

while (i >= 0)
{
    AddHint(_keys[i]);
    i--;
}

GroupEnd();
var _preset_count = 0;
var _presets = [];
GroupBegin("room_names");

for (i = 0; room_exists(i); i++)
{
    var _name = room_get_name(i);
    
    if (string_starts_with(_name, "r_prce_") || string_starts_with(_name, "r_prb_") || string_starts_with(_name, "r_prc_") || string_starts_with(_name, "r_prcat_") || string_starts_with(_name, "r_prprlg_") || string_starts_with(_name, "r_prcav_"))
    {
        array_push(_presets, _name);
        _preset_count++;
    }
    
    AddHint(_name);
}

GroupEnd();
GroupBegin("room_presets");
i = _preset_count - 1;

while (i >= 0)
{
    AddHint(_presets[i]);
    i--;
}

GroupEnd();
GroupBegin("forcerumor_mode");
AddHintString("none", "always", "free", "paid");
GroupEnd();
GroupBegin("forcerumor_kind");
_keys = ds_map_keys_to_array(global.rumors_map_keys);
AddHint("All", "all", 232);
FOREACH(_keys, function(arg0)
{
    var _locations = ds_map_find_value(global.rumors_map_keys, arg0);
    AddHint(arg0, string_join_ext(",", _locations), 15967);
});
GroupEnd();
GroupBegin("object_index");
FOREACH(_object_ids, function(arg0)
{
    var _name = object_get_name(arg0);
    AddHint(_name, _name);
});
GroupEnd();
var _quest_ids = variable_struct_get_names(global.__quest_definitions);
var _def_list = [];
GroupBegin("quest_id");
i = array_length(_quest_ids) - 1;

while (i >= 0)
{
    var _quest_id = _quest_ids[i];
    var _def = scr_quest_definition_get(_quest_id);
    
    if (!__is_undefined(_def))
    {
        array_push(_def_list, _def);
        
        if (string_starts_with(_quest_id, "quest"))
            AddHint(string_delete(_quest_id, 1, 5), _quest_id);
        else
            AddHint(_quest_id);
    }
    
    i--;
}

GroupEnd();
i = array_length(_def_list) - 1;

while (i >= 0)
{
    var _def = _def_list[i];
    var _quest_id = string(_def.name);
    var _tasks = _def.task_list;
    var _task_count = array_length(_tasks);
    
    if (_task_count == 0)
    {
    }
    else
    {
        GroupBegin("quest_task_" + _quest_id);
        var _prefix_length = 0;
        var _task_name = _tasks[0].name;
        
        if (string_starts_with(_task_name, _quest_id))
        {
            _prefix_length = string_length(_quest_id);
            
            if (string_char_at(_task_name, _prefix_length + 1) == "_")
                _prefix_length++;
        }
        
        var j = _task_count - 1;
        
        while (j >= 0)
        {
            var _task = _tasks[j];
            _task_name = _task.name;
            
            if (_prefix_length)
                AddHint("#" + string(j + 1) + " " + string_delete(_task_name, 1, _prefix_length), _task_name);
            else
                AddHint("#" + string(j + 1) + " " + _task_name);
            
            j--;
        }
        
        GroupEnd();
    }
    
    i--;
}

GroupBegin("quest_action");
AddHintString("progress", "start", "complete", "fail");
GroupEnd();
GroupBegin("perks");
FOREACH(_perk_ids, function(arg0)
{
    var _name = object_get_name(arg0);
    var _text = string_delete(_name, 1, 7);
    AddHint(_text, _name, object_get_sprite(arg0));
});
GroupEnd();
GroupBegin("devinfo_feature");
AddHintString("none", "health", "damage", "globalmap", "time", "technical", "psyche", "dialogue", "full", "default", "perks");
GroupEnd();
GroupBegin("settlement_situation");
FOREACH(_situation_names, function(arg0)
{
    AddHint(arg0, arg0, __asset_get_index("s_journal_situation_" + arg0));
});
AddHint("clear", "clear", 12504);
GroupEnd();
