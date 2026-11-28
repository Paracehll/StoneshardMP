function detailed_items_get_quest_info(arg0)
{
    var _item = arg0;
    
    if (!instance_exists(_item))
        return "";
    
    var _result = "";
    var _idName = "";
    var _objIndex = -4;
    var _data = -4;
    var _customQuestId = -4;
    
    with (_item)
    {
        _objIndex = object_index;
        
        if (variable_instance_exists(id, "data") && ds_exists(data, ds_type_map))
            _data = data;
        
        if (object_index == o_inv_slot)
        {
            if (variable_instance_exists(id, "loot_object") && loot_object != -4)
                _objIndex = loot_object;
            
            if (_data != -4)
            {
                _idName = ds_map_find_value_ext(_data, "idName", "");
                
                if (ds_map_exists(_data, "item_retrieval_quest"))
                {
                    var _q = ds_map_find_value(_data, "item_retrieval_quest");
                    
                    if (_q != -4 && _q != "N/A" && _q != "")
                        _customQuestId = _q;
                }
            }
        }
        else if (variable_instance_exists(id, "idName") && is_string(idName))
        {
            _idName = idName;
        }
        else
        {
            _idName = object_get_name(object_index);
        }
        
        if (variable_instance_exists(id, "item_retrieval_quest") && item_retrieval_quest != -4 && item_retrieval_quest != "N/A" && item_retrieval_quest != "")
            _customQuestId = item_retrieval_quest;
    }
    
    var _objName = (is_numeric(_objIndex) && object_exists(_objIndex)) ? object_get_name(_objIndex) : "";
    var _cleanName = (_idName != "") ? _idName : _objName;
    _cleanName = string_lower(_cleanName);
    
    if (string_pos("o_inv_", _cleanName) == 1)
        _cleanName = string_delete(_cleanName, 1, 6);
    
    var _objNameLower = string_lower(_objName);
    var _matchedQuests = [];
    
    if (_cleanName == "agrimony" || _objNameLower == "o_inv_agrimony")
        array_push(_matchedQuests, ["fetchFried", 1, gml_Script_detailed_items_get_npc_text("frid"), gml_Script_detailed_items_get_npc_text("osbrook")]);
    else if (_cleanName == "fleawort" || _objNameLower == "o_inv_fleawort")
        array_push(_matchedQuests, ["fetchFried", 1, gml_Script_detailed_items_get_npc_text("frid"), gml_Script_detailed_items_get_npc_text("osbrook")]);
    else if (_cleanName == "mint" || _cleanName == "spearmint" || _cleanName == "peppermint" || _objNameLower == "o_inv_mint")
        array_push(_matchedQuests, ["fetchFried", 1, gml_Script_detailed_items_get_npc_text("frid"), gml_Script_detailed_items_get_npc_text("osbrook")]);
    else if (_cleanName == "pelt_bear" || _cleanName == "bear_pelt" || _objNameLower == "o_inv_pelt_bear")
        array_push(_matchedQuests, ["fetchOrmond", 1, gml_Script_detailed_items_get_npc_text("hold"), gml_Script_detailed_items_get_npc_text("osbrook")]);
    else if (_cleanName == "battle_cleaver" || _cleanName == "cleaver" || _cleanName == "home_made_sword" || _cleanName == "homemade_sword" || _objNameLower == "o_inv_battle_cleaver" || _objNameLower == "o_inv_home_made_sword")
        array_push(_matchedQuests, ["fetchJebar", 3, gml_Script_detailed_items_get_npc_text("jebar"), gml_Script_detailed_items_get_npc_text("osbrook")]);
    else if (_cleanName == "brandy" || _objNameLower == "o_inv_brandy")
        array_push(_matchedQuests, ["fetchRam", 1, gml_Script_detailed_items_get_npc_text("ram"), gml_Script_detailed_items_get_npc_text("osbrook")]);
    else if (_cleanName == "pelt_bison" || _cleanName == "bison_pelt" || _cleanName == "bison_horns" || _cleanName == "horns_bison" || _objNameLower == "o_inv_pelt_bison" || _objNameLower == "o_inv_bison_horns")
        array_push(_matchedQuests, ["fetchBert", 1, gml_Script_detailed_items_get_npc_text("bert"), gml_Script_detailed_items_get_npc_text("osbrook")]);
    else if (_cleanName == "iron_ingot" || _cleanName == "ingot_iron" || _objNameLower == "o_inv_iron_ingot")
        array_push(_matchedQuests, ["fetchDietrich", 5, gml_Script_detailed_items_get_npc_text("dietrich"), gml_Script_detailed_items_get_npc_text("mannshire")]);
    else if (_cleanName == "moose_horns" || _cleanName == "deer_horns" || _cleanName == "horns_moose" || _cleanName == "horns_deer" || _objNameLower == "o_inv_moose_horns" || _objNameLower == "o_inv_deer_horns")
        array_push(_matchedQuests, ["fetchGerlot", 1, gml_Script_detailed_items_get_npc_text("gerlot"), gml_Script_detailed_items_get_npc_text("mannshire")]);
    else if (_cleanName == "herbarium" || _objNameLower == "o_inv_herbarium")
        array_push(_matchedQuests, ["mannshireHerbalist", 1, gml_Script_detailed_items_get_npc_text("josh"), gml_Script_detailed_items_get_npc_text("mannshire")]);
    else if (_cleanName == "ruby" || _cleanName == "gem_ruby" || _objNameLower == "o_inv_ruby")
        array_push(_matchedQuests, ["VogtCarpenterBribe", 1, gml_Script_detailed_items_get_npc_text("noel"), gml_Script_detailed_items_get_npc_text("brynn")]);
    else if (_cleanName == "wine2" || _cleanName == "elven_wine" || _cleanName == "ice_wine" || _objNameLower == "o_inv_wine2")
        array_push(_matchedQuests, ["VogtSmithBribe", 3, gml_Script_detailed_items_get_npc_text("giles"), gml_Script_detailed_items_get_npc_text("brynn")]);
    else if (_cleanName == "quest_plane" || _cleanName == "plane" || _objNameLower == "o_inv_quest_plane")
        array_push(_matchedQuests, ["LostPlane", 1, gml_Script_detailed_items_get_npc_text("rickert"), gml_Script_detailed_items_get_npc_text("osbrook")]);
    else if (_cleanName == "key_mill" || _cleanName == "mill_key" || _objNameLower == "o_inv_key_mill")
        array_push(_matchedQuests, ["MillersLostKey", 1, gml_Script_detailed_items_get_npc_text("miller"), gml_Script_detailed_items_get_npc_text("osbrook_mill")]);
    else if (_cleanName == "aeon_tabula" || _cleanName == "black_tablet" || _objNameLower == "o_inv_aeon_tabula")
        array_push(_matchedQuests, ["BlackTablet", 1, gml_Script_detailed_items_get_npc_text("lowcrey"), gml_Script_detailed_items_get_npc_text("rotten_willow")]);
    else if ((_cleanName == "comm_wine" || _objNameLower == "o_inv_comm_wine") && (_data != -4 && ds_map_find_value_ext(_data, "vineryThiefIndicator", false)))
        array_push(_matchedQuests, ["VineryThief", 1, gml_Script_detailed_items_get_npc_text("vineyard_owner"), gml_Script_detailed_items_get_npc_text("mannshire_vineyard")]);
    else if (_cleanName == "bone_cradle" || _objNameLower == "o_inv_bone_cradle")
        array_push(_matchedQuests, ["questManticore", 1, gml_Script_detailed_items_get_npc_text("lowcrey"), gml_Script_detailed_items_get_npc_text("rotten_willow")]);
    else if (_cleanName == "note_lootedhomestead" || _objNameLower == "o_inv_note_lootedhomestead")
        array_push(_matchedQuests, ["artisan_tailor03", 1, gml_Script_detailed_items_get_npc_text("artisan_tailor"), gml_Script_detailed_items_get_npc_text("brynn")]);
    else if (_cleanName == "letter_emissar" || _cleanName == "emissarletter" || _cleanName == "bern_letter" || _objNameLower == "o_inv_letter_emissar" || _objNameLower == "o_inv_bern_letter")
        array_push(_matchedQuests, ["EmissarLetter", 1, gml_Script_detailed_items_get_npc_text("rickerd"), gml_Script_detailed_items_get_npc_text("osbrook")]);
    
    if (_customQuestId != -4 && _customQuestId != "N/A" && _customQuestId != "")
    {
        var _alreadyIncluded = false;
        
        for (var _chk = 0; _chk < array_length(_matchedQuests); _chk++)
        {
            if (_matchedQuests[_chk][0] == _customQuestId)
            {
                _alreadyIncluded = true;
                break;
            }
        }
        
        if (!_alreadyIncluded)
            array_push(_matchedQuests, [_customQuestId, 1, "", ""]);
    }
    
    var _totalMatched = array_length(_matchedQuests);
    
    if (_totalMatched == 0)
        return "";
    
    var _countKey = (_cleanName != "") ? _cleanName : ((_idName != "") ? _idName : _objName);
    var _invCount = gml_Script_detailed_items_count_bag(_countKey);
    var _stashCount = gml_Script_detailed_items_count_stash(_countKey);
    
    for (var _i = 0; _i < _totalMatched; _i++)
    {
        var _qEntry = _matchedQuests[_i];
        var _questId = _qEntry[0];
        var _reqCount = _qEntry[1];
        var _npcName = _qEntry[2];
        var _locName = _qEntry[3];
        var _questTitle = _questId;
        
        if (variable_global_exists("quest_text") && ds_exists(global.quest_text, ds_type_map))
        {
            var _t = ds_map_find_value_ext(global.quest_text, _questId, "");
            
            if (_t == "" || _t == "N/A")
                _t = ds_map_find_value_ext(global.quest_text, _questId + "_name", "");
            
            if (_t == "" || _t == "N/A")
                _t = ds_map_find_value_ext(global.quest_text, _questId + "_title", "");
            
            if (_t != "" && _t != "N/A")
                _questTitle = _t;
        }
        
        var _isComplete = false;
        var _isStarted = false;
        
        if (script_exists(scr_quest_get_complete))
            _isComplete = scr_quest_get_complete(_questId);
        
        if (!_isComplete && script_exists(scr_quest_get_started))
            _isStarted = scr_quest_get_started(_questId);
        
        var _npcSuffix = "";
        
        if (_npcName != "")
        {
            if (_locName != "")
                _npcSuffix = " (" + gml_Script_detailed_items_text("npc_label") + ": " + _npcName + " · " + _locName + ")";
            else
                _npcSuffix = " (" + gml_Script_detailed_items_text("npc_label") + ": " + _npcName + ")";
        }
        
        if (_result != "")
            _result += "\n";
        
        if (_isComplete)
            _result += ("[" + gml_Script_detailed_items_text("quest_header") + ": " + _questTitle + "] [" + gml_Script_detailed_items_text("completed") + "]" + _npcSuffix);
        else if (_isStarted)
            _result += ("[" + gml_Script_detailed_items_text("quest_header") + ": " + _questTitle + "] [" + gml_Script_detailed_items_text("in_progress") + "]" + _npcSuffix + "\n" + gml_Script_detailed_items_text("required") + ": " + string(_reqCount) + " (" + gml_Script_detailed_items_text("bag") + ": " + string(_invCount) + " / " + gml_Script_detailed_items_text("chest") + ": " + string(_stashCount) + ")");
        else
            _result += ("[" + gml_Script_detailed_items_text("quest_header") + ": " + _questTitle + "] [" + gml_Script_detailed_items_text("not_started") + "]" + _npcSuffix + "\n" + gml_Script_detailed_items_text("required") + ": " + string(_reqCount) + " (" + gml_Script_detailed_items_text("bag") + ": " + string(_invCount) + " / " + gml_Script_detailed_items_text("chest") + ": " + string(_stashCount) + ")");
    }
    
    return _result;
}
