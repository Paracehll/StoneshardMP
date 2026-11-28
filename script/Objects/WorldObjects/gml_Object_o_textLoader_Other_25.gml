switch (number)
{
    case 0:
        if (room == START)
        {
            global.char_text = __dsDebuggerListCreate();
            global.inv_text = __dsDebuggerListCreate();
            global.crafting_category = __dsDebuggerMapCreate();
            global.skill_menu = __dsDebuggerListCreate();
            global.journal_text = __dsDebuggerListCreate();
            global.tier_name = __dsDebuggerMapCreate();
            global.rar_text = __dsDebuggerListCreate();
            global.prefix_text = __dsDebuggerMapCreate();
            global.weap_param_text = __dsDebuggerListCreate();
            global.other_hover = __dsDebuggerListCreate();
            global.attitude_name = __dsDebuggerListCreate();
            global.attitude_desc = __dsDebuggerListCreate();
            global.char_name = __dsDebuggerMapCreate();
            global.class_name = __dsDebuggerMapCreate();
            global.sex_name = __dsDebuggerMapCreate();
            global.race_name = __dsDebuggerMapCreate();
            global.country_name = __dsDebuggerMapCreate();
            global.char_desc = __dsDebuggerMapCreate();
            global.sex_desc = __dsDebuggerMapCreate();
            global.country_desc = __dsDebuggerMapCreate();
            global.psychic_name = __dsDebuggerListCreate();
            global.psychic_mid_text = __dsDebuggerListCreate();
            global.psychic_info = __dsDebuggerListCreate();
            global.psychic_desc = __dsDebuggerListCreate();
            global.context_menu = __dsDebuggerListCreate();
            global.button_hover = __dsDebuggerListCreate();
            global.control_buttons_text = __dsDebuggerListCreate();
            global.trade_category = __dsDebuggerListCreate();
            global.map_text = __dsDebuggerListCreate();
            global.rep_sources_pos = __dsDebuggerListCreate();
            global.rep_sources_neg = __dsDebuggerListCreate();
            global.rep_history = __dsDebuggerMapCreate();
            global.rep_perk_titles = __dsDebuggerMapCreate();
            global.rep_perk_effects = __dsDebuggerMapCreate();
            global.rep_perk_descriptions = __dsDebuggerMapCreate();
            global.rep_situation_titles = __dsDebuggerMapCreate();
            global.rep_situation_effects = __dsDebuggerMapCreate();
            global.rep_situation_descriptions = __dsDebuggerMapCreate();
            global.rep_other = __dsDebuggerListCreate();
            global.trade_tooltip = __dsDebuggerMapCreate();
            global.tier_description = __dsDebuggerMapCreate();
            global.rumor_name = __dsDebuggerMapCreate();
            global.sight_text = __dsDebuggerMapCreate();
        }
        
        var _array = scr_tableLoad(table_text);
        scr_tableWriteList(global.char_text, _array, "Char_panel");
        scr_tableWriteList(global.inv_text, _array, "Invent");
        scr_tableWriteMap(global.crafting_category, _array, "crafting_category");
        scr_tableWriteList(global.skill_menu, _array, "Skill_menu");
        scr_tableWriteList(global.journal_text, _array, "Journal_menu");
        scr_tableWriteMap(global.tier_name, _array, "Tier_name");
        scr_tableWriteList(global.rar_text, _array, "rarity");
        scr_tableWriteMap(global.prefix_text, _array, "prefix");
        scr_tableWriteList(global.weap_param_text, _array, "weap_param");
        scr_tableWriteList(global.other_hover, _array, "other_hover");
        scr_tableWriteList(global.attitude_name, _array, "attitude_name");
        scr_tableWriteList(global.attitude_desc, _array, "attitude_desc");
        scr_tableWriteMap(global.char_name, _array, "char_name");
        scr_tableWriteMap(global.class_name, _array, "class_name");
        scr_tableWriteMap(global.sex_name, _array, "sex_name");
        scr_tableWriteMap(global.race_name, _array, "race_name");
        scr_tableWriteMap(global.country_name, _array, "country_name");
        scr_tableWriteMap(global.char_desc, _array, "char_desc");
        scr_tableWriteMap(global.sex_desc, _array, "sex_desc");
        scr_tableWriteMap(global.country_desc, _array, "country_desc");
        scr_tableWriteList(global.psychic_name, _array, "psychic_name");
        scr_tableWriteList(global.psychic_mid_text, _array, "psychic_mid_text");
        scr_tableWriteList(global.psychic_info, _array, "psychic_info");
        scr_tableWriteList(global.psychic_desc, _array, "psychic_desc");
        scr_tableWriteList(global.context_menu, _array, "context_menu");
        scr_tableWriteList(global.button_hover, _array, "button_hover");
        scr_tableWriteList(global.control_buttons_text, _array, "control_buttons");
        scr_tableWriteList(global.trade_category, _array, "trade_category");
        scr_tableWriteList(global.map_text, _array, "map");
        scr_tableWriteList(global.rep_sources_pos, _array, "rep_sources_pos");
        scr_tableWriteList(global.rep_sources_neg, _array, "rep_sources_neg");
        scr_tableWriteMap(global.rep_history, _array, "rep_history");
        scr_tableWriteMap(global.rep_perk_titles, _array, "rep_perks");
        scr_tableWriteMap(global.rep_perk_effects, _array, "rep_perks_effect");
        scr_tableWriteMap(global.rep_perk_descriptions, _array, "rep_perks_flavor");
        scr_tableWriteMap(global.rep_situation_titles, _array, "situation_name");
        scr_tableWriteMap(global.rep_situation_effects, _array, "situation_effect");
        scr_tableWriteMap(global.rep_situation_descriptions, _array, "situation_desc");
        scr_tableWriteList(global.rep_other, _array, "rep_other");
        scr_tableWriteMap(global.trade_tooltip, _array, "trade_tooltip");
        scr_tableWriteMap(global.tier_description, _array, "skilltree_hover");
        scr_tableWriteMap(global.rumor_name, _array, "rumor_name");
        scr_tableWriteMap(global.sight_text, _array, "sight");
        break;
    
    case 1:
        if (room == START)
        {
            global.consum_name = __dsDebuggerMapCreate();
            global.consum_mid = __dsDebuggerMapCreate();
            global.consum_desc = __dsDebuggerMapCreate();
            global.consum_type = __dsDebuggerMapCreate();
            global.consum_type_hover = __dsDebuggerMapCreate();
        }
        
        var _array = scr_tableLoad(table_items);
        scr_tableWriteMap(global.consum_name, _array, "consum_name");
        scr_tableWriteMap(global.consum_mid, _array, "consum_mid");
        scr_tableWriteMap(global.consum_desc, _array, "consum_desc");
        scr_tableWriteMap(global.consum_type, _array, "consum_type");
        scr_tableWriteMap(global.consum_type_hover, _array, "consum_type_hover");
        break;
    
    case 2:
        if (room == START)
        {
            global.buff_name_text = __dsDebuggerMapCreate();
            global.buff_type_text = __dsDebuggerListCreate();
            global.buff_desc_text = __dsDebuggerMapCreate();
        }
        
        var _array = scr_tableLoad(table_effects);
        scr_tableWriteMap(global.buff_name_text, _array, "buff_name");
        scr_tableWriteList(global.buff_type_text, _array, "buff_type");
        scr_tableWriteMap(global.buff_desc_text, _array, "buff_desc");
        break;
    
    case 3:
        if (room == START)
        {
            global.skill_name_text = __dsDebuggerMapCreate();
            global.skill_desc = __dsDebuggerMapCreate();
            global.skill_info_text = __dsDebuggerListCreate();
            global.skill_category = __dsDebuggerListCreate();
            global.skill_type = __dsDebuggerListCreate();
            global.skill_subtype = __dsDebuggerMapCreate();
            global.skill_mid_text = __dsDebuggerListCreate();
            global.skill_subtype = __dsDebuggerMapCreate();
        }
        
        var _array = scr_tableLoad(table_skills);
        scr_tableWriteMap(global.skill_name_text, _array, "skill_name");
        scr_tableWriteMap(global.skill_desc, _array, "skill_desc");
        scr_tableWriteList(global.skill_info_text, _array, "skill_info_text");
        scr_tableWriteList(global.skill_category, _array, "skill_category");
        scr_tableWriteList(global.skill_type, _array, "skill_type");
        scr_tableWriteMap(global.skill_subtype, _array, "skill_subtype");
        scr_tableWriteList(global.skill_mid_text, _array, "skill_mid_text");
        scr_tableWriteMap(global.skill_subtype, _array, "skill_subtype");
        break;
    
    case 4:
        if (room == START)
        {
            global.weapon_name = __dsDebuggerMapCreate();
            global.weapon_desc = __dsDebuggerMapCreate();
            global.weapon_type = __dsDebuggerMapCreate();
            global.weapon_pronoun = __dsDebuggerMapCreate();
            global.armor_pronoun = __dsDebuggerMapCreate();
            global.weapon_type_gender = __dsDebuggerMapCreate();
            global.armor_class = __dsDebuggerMapCreate();
            global.item_tier = __dsDebuggerListCreate();
            global.item_material = __dsDebuggerMapCreate();
        }
        
        var _array = scr_tableLoad(table_equipment);
        scr_tableWriteMap(global.weapon_name, _array, "weapon_name");
        scr_tableWriteMap(global.weapon_desc, _array, "weapon_desc");
        scr_tableWriteMap(global.weapon_name, _array, "armor_name", false);
        scr_tableWriteMap(global.weapon_desc, _array, "armor_desc", false);
        scr_tableWriteMap(global.weapon_type, _array, "weapon_type");
        scr_tableWriteMap(global.weapon_pronoun, _array, "weapon_pronoun");
        scr_tableWriteMap(global.armor_pronoun, _array, "armor_pronoun");
        scr_tableWriteMap(global.weapon_type_gender, _array, "weapon_type_gender");
        scr_tableWriteMap(global.armor_class, _array, "armor_class");
        scr_tableWriteList(global.item_tier, _array, "item_tier");
        scr_tableWriteMap(global.item_material, _array, "item_material");
        break;
    
    case 5:
        if (room == START)
        {
            global.potion_name = __dsDebuggerMapCreate();
            global.potion_effect = __dsDebuggerMapCreate();
            global.potion_quality = __dsDebuggerListCreate();
            global.potion_desc = __dsDebuggerMapCreate();
        }
        
        var _array = scr_tableLoad(table_potions);
        scr_tableWriteMap(global.potion_name, _array, "potion_name");
        scr_tableWriteMap(global.potion_effect, _array, "potion_effect");
        scr_tableWriteList(global.potion_quality, _array, "potion_quality");
        scr_tableWriteMap(global.potion_desc, _array, "potion_desc");
        break;
    
    case 6:
        if (room == START)
        {
            global.attribute = __dsDebuggerMapCreate();
            global.attribute_desc = __dsDebuggerMapCreate();
            global.attribute_trade_hover = __dsDebuggerMapCreate();
        }
        
        var _array = scr_tableLoad(table_attributes);
        scr_tableWriteMap(global.attribute, _array, "attribute_text");
        scr_tableWriteMap(global.attribute_desc, _array, "attribute_desc");
        scr_tableWriteMap(global.attribute_trade_hover, _array, "attribute_trade_hover");
        break;
    
    case 7:
        if (room == START)
        {
            global.prologue_text = __dsDebuggerListCreate();
            global.dialog_voice = __dsDebuggerListCreate();
        }
        
        var _array = scr_tableLoad(table_prologue);
        var _arrayHeight = array_height_2d(_array);
        var _voiceIndex = array_length_2d(_array, 0) - 3;
        __dsDebuggerListClear(global.dialog_voice);
        
        for (var _i = 1; _i < _arrayHeight; _i++)
            ds_list_add(global.dialog_voice, _array[_i][_voiceIndex]);
        
        scr_tableWriteList(global.prologue_text, _array, "prologue_text");
        break;
    
    case 8:
        if (room == START)
        {
            global.book_name = __dsDebuggerMapCreate();
            global.book_content = __dsDebuggerMapCreate();
            global.book_mid_text = __dsDebuggerMapCreate();
            global.book_desc = __dsDebuggerMapCreate();
            global.book_type = __dsDebuggerMapCreate();
        }
        
        var _array = scr_tableLoad(table_books);
        scr_tableWriteMap(global.book_name, _array, "book_name");
        scr_tableWriteMap(global.book_content, _array, "book_content");
        scr_tableWriteMap(global.book_mid_text, _array, "book_mid_text");
        scr_tableWriteMap(global.book_desc, _array, "book_desc");
        scr_tableWriteMap(global.book_type, _array, "book_type");
        break;
    
    case 9:
        global.potion_block = scr_tableLoad(table_potions_stats);
        break;
    
    case 10:
        if (room == START)
        {
            global.curse_name = __dsDebuggerMapCreate();
            global.curse_desc = __dsDebuggerMapCreate();
        }
        
        var _array = scr_tableLoad(table_curses);
        scr_tableWriteMap(global.curse_name, _array, "curse_name");
        scr_tableWriteMap(global.curse_desc, _array, "curse_desc");
        break;
    
    case 11:
        if (room == START)
        {
            global.speech_text = __dsDebuggerListCreate();
            global.speech_chance = __dsDebuggerMapCreate();
        }
        
        var _array = scr_tableLoad(table_speech);
        scr_tableWriteList(global.speech_text, _array, "speech");
        scr_tableWriteMap(global.speech_chance, _array, "CHANCE");
        var _mapSize = ds_map_size(global.speech_chance);
        var _key = ds_map_find_first(global.speech_chance);
        
        repeat (_mapSize)
        {
            var _value = ds_map_find_value(global.speech_chance, _key);
            ds_map_set(global.speech_chance, _key, real(_value));
            _key = ds_map_find_next(global.speech_chance, _key);
        }
        
        break;
    
    case 12:
        if (room == START)
            global.keycode_map = __dsDebuggerMapCreate();
        
        var _array = scr_tableLoad(table_controls);
        scr_tableWriteMap(global.keycode_map, _array, "keyboard");
        break;
    
    case 13:
        if (room == START)
        {
            global.enemy_name = __dsDebuggerMapCreate();
            global.enemy_desc = __dsDebuggerMapCreate();
            global.enemy_type = __dsDebuggerMapCreate();
            global.enemy_faction = __dsDebuggerMapCreate();
            global.enemy_level = __dsDebuggerListCreate();
        }
        
        var _array = scr_tableLoad(table_mobs);
        scr_tableWriteMap(global.enemy_name, _array, "enemy_name");
        scr_tableWriteMap(global.enemy_desc, _array, "enemy_desc");
        scr_tableWriteMap(global.enemy_type, _array, "enemy_type");
        scr_tableWriteMap(global.enemy_faction, _array, "enemy_faction");
        scr_tableWriteMap(global.enemy_faction, _array, "enemy_faction");
        scr_tableWriteList(global.enemy_level, _array, "enemy_level");
        break;
    
    case 14:
        if (room == START)
        {
            global.contracts_text = __dsDebuggerListCreate();
            global.contracts_village = __dsDebuggerListCreate();
            global.contracts_village_key_index = __dsDebuggerMapCreate();
            ds_map_set(global.contracts_village_key_index, "Osbrook", 1);
            ds_map_set(global.contracts_village_key_index, "Mannshire", 2);
            ds_map_set(global.contracts_village_key_index, "RottenWillow", 3);
            ds_map_set(global.contracts_village_key_index, "Brynn", 4);
            ds_map_set(global.contracts_village_key_index, "Denbrie", 5);
            ds_map_set(global.contracts_village_key_index, "OsbrookBrewery", 6);
        }
        
        var _array = scr_tableLoad(table_contracts);
        scr_tableWriteList(global.contracts_text, _array, "contracts_text");
        scr_tableWriteList(global.contracts_village, _array, "village_names");
        break;
    
    case 15:
        if (room == START)
        {
            global.crypt_prefix = __dsDebuggerListCreate();
            global.bastion_prefix = __dsDebuggerListCreate();
            global.bastion_name = __dsDebuggerListCreate();
            global.crypt_name = __dsDebuggerListCreate();
            global.crypt_preset_name = __dsDebuggerListCreate();
            global.bastion_preset_name = __dsDebuggerListCreate();
            global.dungeon_preset_name = __dsDebuggerListCreate();
            global.cave_preset_name = __dsDebuggerListCreate();
            global.crypt_article = __dsDebuggerListCreate();
            global.bastion_article = __dsDebuggerListCreate();
            global.catacombs_article = __dsDebuggerListCreate();
            global.caves_article = __dsDebuggerListCreate();
        }
        
        var _array = scr_tableLoad(table_dungeons);
        scr_tableWriteList(global.crypt_prefix, _array, "crypt_prefix");
        scr_tableWriteList(global.bastion_prefix, _array, "bastion_prefix");
        scr_tableWriteList(global.bastion_name, _array, "bastion_name");
        scr_tableWriteList(global.crypt_name, _array, "crypt_name");
        scr_tableWriteList(global.crypt_preset_name, _array, "crypt_preset");
        scr_tableWriteList(global.bastion_preset_name, _array, "bastion_preset");
        scr_tableWriteList(global.dungeon_preset_name, _array, "catacombs_preset");
        scr_tableWriteList(global.cave_preset_name, _array, "caves_preset");
        scr_tableWriteList(global.crypt_article, _array, "crypt_article");
        scr_tableWriteList(global.bastion_article, _array, "bastion_article");
        scr_tableWriteList(global.catacombs_article, _array, "catacombs_article");
        scr_tableWriteList(global.caves_article, _array, "caves_article");
        break;
    
    case 16:
        if (room == START)
        {
            global.miniboss_name = __dsDebuggerListCreate();
            global.miniboss_brigand_titles = __dsDebuggerListCreate();
            global.miniboss_necromancer_titles = __dsDebuggerListCreate();
            global.miniboss_hero_titles = __dsDebuggerListCreate();
            global.miniboss_noble_titles = __dsDebuggerListCreate();
            global.miniboss_proselyte_titles = __dsDebuggerListCreate();
            global.miniboss_proselyte_prefixes = __dsDebuggerListCreate();
            global.miniboss_proselyte_prefixes_fem = __dsDebuggerListCreate();
            global.miniboss_proselyte_name_prefixes = __dsDebuggerListCreate();
            global.miniboss_proselyte_name_suffixes = __dsDebuggerListCreate();
        }
        
        var _array = scr_tableLoad(table_bosses);
        scr_tableWriteList(global.miniboss_brigand_titles, _array, "brigand_title");
        scr_tableWriteList(global.miniboss_necromancer_titles, _array, "necromancer_title");
        scr_tableWriteList(global.miniboss_hero_titles, _array, "hero_title");
        scr_tableWriteList(global.miniboss_noble_titles, _array, "noble_title");
        scr_tableWriteList(global.miniboss_proselyte_titles, _array, "proselyte_title");
        scr_tableWriteList(global.miniboss_proselyte_prefixes, _array, "proselyte_prefix");
        scr_tableWriteList(global.miniboss_proselyte_prefixes_fem, _array, "proselyte_prefix_fem");
        scr_tableWriteList(global.miniboss_proselyte_name_prefixes, _array, "proselyte_name_prefix");
        scr_tableWriteList(global.miniboss_proselyte_name_suffixes, _array, "proselyte_name_suffix");
        break;
    
    case 17:
        if (room == START)
        {
            global.npc_names = __dsDebuggerListCreate();
            global.npc_info = __dsDebuggerMapCreate();
            global.npc_constant_name = __dsDebuggerListCreate();
            global.npc_names_save = __dsDebuggerListCreate();
        }
        
        var _array = scr_tableLoad(table_names);
        scr_tableWriteList(global.npc_names, _array, "Names");
        scr_tableWriteMap(global.npc_info, _array, "NPC_info");
        scr_tableWriteList(global.npc_constant_name, _array, "Constant_Name");
        ds_list_copy(global.npc_names_save, global.npc_names);
        break;
    
    case 18:
        if (room == START)
        {
            global.actionsLogText = __dsDebuggerMapCreate();
            global.actionsLogWords = __dsDebuggerMapCreate();
            global.actionsLogActions = __dsDebuggerMapCreate();
            global.actionsLogDamages = __dsDebuggerMapCreate();
            global.actionsLogSymbols = __dsDebuggerMapCreate();
            global.actionsLogDirections = __dsDebuggerMapCreate();
            global.actionsLogAOE = __dsDebuggerMapCreate();
            global.actionsLogMissile = __dsDebuggerMapCreate();
            global.actionsLogBattleExcluded = __dsDebuggerListCreate();
            ds_list_add(global.actionsLogBattleExcluded, "throwShatter", "search", "spotTrap", "mine", "playerPickupItems", "playerDropItems", "containerDropItems", "speech", "read", "shout", "bonfireOn", "bonfireOff", "hunger0", "hunger1", "hunger2", "hunger3", "thrist1", "thrist2", "thrist3", "foodSpoliageSoon", "foodSpoliage", "beebombSpoliage", "repAllTownsUp", "repAllTownsDown", "repVillageUp", "repVillageDown", "repFactionUp", "repFactionDown", "newLocation");
        }
        
        var _array = scr_tableLoad(table_log);
        scr_tableWriteMap(global.actionsLogText, _array, "text");
        scr_tableWriteMap(global.actionsLogWords, _array, "words");
        scr_tableWriteMap(global.actionsLogActions, _array, "actions");
        scr_tableWriteMap(global.actionsLogDamages, _array, "damages");
        scr_tableWriteMap(global.actionsLogSymbols, _array, "symbols");
        scr_tableWriteMap(global.actionsLogDirections, _array, "direction");
        scr_tableWriteMap(global.actionsLogAOE, _array, "aoe");
        scr_tableWriteMap(global.actionsLogMissile, _array, "missile");
        break;
    
    case 19:
        if (room == START)
            global.color_hovers_text = __dsDebuggerMapCreate();
        
        var _array = scr_tableLoad(table_gui);
        scr_tableWriteMap(global.color_hovers_text, _array, "text");
        break;
    
    case 20:
        if (room == START)
        {
            global.credits_title = __dsDebuggerMapCreate();
            global.credits_text = __dsDebuggerMapCreate();
            global.backersTextList = __dsDebuggerListCreate();
            var _backersArray = scr_tableLoad(table_backers);
            var _backersArrayHeight = array_length(_backersArray);
            var _backers = 0;
            var _maxBackers = 20;
            var _backersString = "";
            
            for (var _i = 1; _i < _backersArrayHeight; _i++)
            {
                var _name = _backersArray[_i][0];
                var _nickname = _backersArray[_i][1];
                var _backerString = "";
                
                if (string_length(_name))
                    _backerString += _name;
                
                if (string_length(_nickname))
                {
                    if (string_length(_backerString))
                        _backerString += (" (" + _nickname + ")");
                    else
                        _backerString += _nickname;
                }
                
                _backersString += ("\n" + _backerString);
                _backers++;
                
                if (_backers == _maxBackers)
                {
                    ds_list_add(global.backersTextList, _backersString);
                    _backers = 0;
                    _backersString = "";
                }
            }
            
            if (string_length(_backersString))
                ds_list_add(global.backersTextList, _backersString);
            
            if (ds_list_size(global.backersTextList) % 2)
                ds_list_add(global.backersTextList, "");
        }
        
        var _array = scr_tableLoad(table_credits);
        scr_tableWriteMap(global.credits_title, _array, "title");
        scr_tableWriteMap(global.credits_text, _array, "text");
        break;
    
    case 21:
        if (room == START)
            global.hints_text = __dsDebuggerMapCreate();
        
        var _array = scr_tableLoad(table_hints);
        scr_tableWriteMap(global.hints_text, _array, "text");
        break;
    
    case 22:
        if (room == START)
            global.quest_text = __dsDebuggerMapCreate();
        
        var _array = scr_tableLoad(table_quests);
        scr_tableWriteMap(global.quest_text, _array, "text");
        break;
    
    case 23:
        if (room == START)
            global.dialog_answer = __dsDebuggerMapCreate();
        
        var _array = scr_tableLoad(table_char_lines);
        scr_tableWriteMap(global.dialog_answer, _array, "dialog_answer");
        break;
    
    case 24:
        if (room == START)
        {
            global.location_titles = __dsDebuggerMapCreate();
            global.location_descriptions = __dsDebuggerMapCreate();
            global.location_dungeon_modifier_text = __dsDebuggerMapCreate();
        }
        
        var _array = scr_tableLoad(table_locations);
        scr_tableWriteMap(global.location_titles, _array, "titles");
        scr_tableWriteMap(global.location_descriptions, _array, "descriptions");
        scr_tableWriteMap(global.location_dungeon_modifier_text, _array, "dungeon_modifier");
        break;
    
    case 25:
        if (room == START)
        {
            global.consum_csv = -4;
            global.consum_stat_data = __dsDebuggerMapCreate();
            var _array = scr_tableLoad(table_items_stats);
            global.consum_csv = scr_table_array_filter(_array);
            scr_array2d_to_map(global.consum_csv, global.consum_stat_data, global.consum_string_attribute);
        }
        
        break;
    
    case 26:
        global.npc_lines = scr_tableLoad(table_lines);
        var _arrayLength = array_length(global.npc_lines[0]);
        var _arrayHeight = array_length(global.npc_lines);
        var _i = _arrayHeight - 1;
        
        while (_i >= 0)
        {
            var _j = _arrayLength - 1;
            
            while (_j >= 0)
            {
                global.npc_lines[_i][_j] = string_replace_all(global.npc_lines[_i][_j], "#", "\n");
                _j--;
            }
            
            _i--;
        }
        
        scr_dialogue_map_init();
        break;
    
    case 27:
        if (room == START)
        {
            global.character_stats_category = __dsDebuggerMapCreate();
            global.character_stats_name = __dsDebuggerMapCreate();
        }
        
        var _array = scr_tableLoad(table_stats);
        scr_tableWriteMap(global.character_stats_category, _array, "category");
        scr_tableWriteMap(global.character_stats_name, _array, "name");
        break;
    
    case 28:
        if (room == START)
        {
            global.caravan_upgrade_category = __dsDebuggerMapCreate();
            global.caravan_upgrade_names = __dsDebuggerMapCreate();
            global.caravan_upgrade_effects = __dsDebuggerMapCreate();
            global.caravan_upgrade_descriptions = __dsDebuggerMapCreate();
            global.caravan_upgrade_type = __dsDebuggerMapCreate();
            global.caravan_travel_text = __dsDebuggerMapCreate();
            global.caravan_other_text = __dsDebuggerListCreate();
            global.caravan_modifiers = __dsDebuggerMapCreate();
            global.caravan_follower_perk_names = __dsDebuggerMapCreate();
            global.caravan_follower_perk_effects = __dsDebuggerMapCreate();
            global.caravan_follower_loyalty_text = __dsDebuggerMapCreate();
            global.caravan_appearance_text = __dsDebuggerMapCreate();
        }
        
        var _array = scr_tableLoad(table_caravan);
        scr_tableWriteMap(global.caravan_upgrade_category, _array, "upgrade_category");
        scr_tableWriteMap(global.caravan_upgrade_names, _array, "upgrade_name");
        scr_tableWriteMap(global.caravan_upgrade_effects, _array, "upgrade_effect");
        scr_tableWriteMap(global.caravan_upgrade_descriptions, _array, "upgrade_desc");
        scr_tableWriteMap(global.caravan_upgrade_type, _array, "upgrade_type");
        scr_tableWriteMap(global.caravan_modifiers, _array, "caravan_modifiers");
        scr_tableWriteMap(global.caravan_travel_text, _array, "travel_text");
        scr_tableWriteList(global.caravan_other_text, _array, "caravan_other");
        scr_tableWriteMap(global.caravan_follower_perk_names, _array, "follower_perk_name");
        scr_tableWriteMap(global.caravan_follower_perk_effects, _array, "follower_perk_effect");
        scr_tableWriteMap(global.caravan_follower_loyalty_text, _array, "follower_loyalty");
        scr_tableWriteMap(global.caravan_appearance_text, _array, "caravan_decor");
        break;
    
    case 29:
        if (room == START)
        {
            global.recipes_food_data = __dsDebuggerMapCreate();
            global.recipes_food_categories_order_list = __dsDebuggerListCreate();
            global.recipes_food_category_order_map = __dsDebuggerMapCreate();
            global.recipes_consums_data = __dsDebuggerMapCreate();
            global.recipes_consums_categories_order_list = __dsDebuggerListCreate();
            global.recipes_consums_category_order_map = __dsDebuggerMapCreate();
            var _iterableArray = [table_recipes_cook, global.recipes_food_data, global.recipes_food_categories_order_list, global.recipes_food_category_order_map, table_recipes_craft, global.recipes_consums_data, global.recipes_consums_categories_order_list, global.recipes_consums_category_order_map];
            var _iterableArrayLength = array_length(_iterableArray);
            
            for (var _i = 0; _i < _iterableArrayLength; _i += 4)
            {
                var _recipesTableScript = _iterableArray[_i];
                var _recipesDataMap = _iterableArray[_i + 1];
                var _recipesCategoriesOrderList = _iterableArray[_i + 2];
                var _recipesCategoryOrderMap = _iterableArray[_i + 3];
                var _recipesDataArray = scr_tableLoad(_recipesTableScript);
                var _recipesDataArrayHeight = array_length(_recipesDataArray);
                var _recipesDataArrayLength = array_length(_recipesDataArray[0]);
                
                for (var _j = 0; _j < _recipesDataArrayHeight; _j++)
                {
                    var _idName = _recipesDataArray[_j][0];
                    
                    if (_idName != "" && _idName != "NAME")
                    {
                        var _categoryKey = _recipesDataArray[_j][1];
                        var _categoryList = ds_map_find_value(_recipesCategoryOrderMap, _categoryKey);
                        
                        if (ds_list_find_index(_recipesCategoriesOrderList, _categoryKey) == -1)
                            ds_list_add(_recipesCategoriesOrderList, _categoryKey);
                        
                        if (__is_undefined(_categoryList))
                        {
                            _categoryList = __dsDebuggerListCreate();
                            ds_map_add_list(_recipesCategoryOrderMap, _categoryKey, _categoryList);
                        }
                        
                        ds_list_add(_categoryList, _idName);
                        var _dataMap = __dsDebuggerMapCreate();
                        
                        for (var _k = 1; _k < _recipesDataArrayLength; _k++)
                        {
                            var _componentKey = _recipesDataArray[0][_k];
                            var _componentValue = _recipesDataArray[_j][_k];
                            ds_map_set(_dataMap, _componentKey, _componentValue);
                        }
                        
                        ds_map_add_map(_recipesDataMap, _idName, _dataMap);
                    }
                }
            }
        }
        
        break;
    
    case 30:
        if (room == START)
            global.enemy_balance_csv = scr_tableLoad(table_mobs_stats);
        
        break;
    
    case 31:
        if (room == START)
        {
            global.skills_stat_csv = scr_tableLoad(table_skills_stats);
            scr_skill_extra_validate_parse(global.skills_stat_csv);
        }
        
        break;
    
    case 32:
        if (room == START)
        {
            global.weapons_csv = scr_tableLoad(table_weapons);
            global.weapons_csv = scr_table_array_filter(global.weapons_csv);
            scr_array2d_to_map(global.weapons_csv, global.weapons_stat, global.weapon_string_attribute);
            global.weapons_slot = __dsDebuggerListCreate();
            ds_list_add(global.weapons_slot, "axe", "sword", "dagger", "mace", "2hsword", "bow", "2hStaff", "crossbow", "spear", "2hmace", "2haxe", "sling");
        }
        
        break;
    
    case 33:
        if (room == START)
        {
            global.armor_csv = scr_tableLoad(table_armor);
            global.armor_csv = scr_table_array_filter(global.armor_csv);
            scr_array2d_to_map(global.armor_csv, global.weapons_stat, global.weapon_string_attribute);
            scr_items_asset_init();
            global.armor_slot = __dsDebuggerListCreate();
            ds_list_add(global.armor_slot, "Waist", "Head", "Chest", "Arms", "Legs", "shield", "Back");
        }
        
        break;
    
    case 34:
        if (room == START)
            global.animals_ai = scr_tableLoad(table_ai);
        
        break;
    
    case 35:
        if (room == START)
        {
            var _contracts_csv = scr_tableLoad(table_contracts_stats);
            global.contract_raw_data = __dsDebuggerMapCreate();
            scr_array2d_to_map(_contracts_csv, global.contract_raw_data);
        }
        
        break;
    
    case 36:
        global.miniboss_type = scr_tableLoad(table_bosses_types);
        break;
    
    case 37:
        if (room == START)
        {
            scr_dungeonSpawnsDoc();
            scr_surfaceSpawnsDoc();
        }
        
        break;
    
    case 38:
        if (room == START)
        {
            var _drop_table_csv = scr_tableLoad(table_drops);
            global.drop_table = __dsDebuggerMapCreate();
            scr_array2d_to_map(_drop_table_csv, global.drop_table);
        }
        
        break;
    
    case 39:
        if (room == START)
        {
            var _drop_table_csv = scr_tableLoad(table_supply_demand);
            global.supply_demand_coef = __dsDebuggerMapCreate();
            scr_array2d_to_map(_drop_table_csv, global.supply_demand_coef);
        }
        
        break;
    
    case 40:
        if (room == START)
        {
            global.attribute_negative = __dsDebuggerMapCreate();
            ds_map_set(global.attribute_negative, "FMB", true);
            ds_map_set(global.attribute_negative, "Poisoning_Chance", true);
            ds_map_set(global.attribute_negative, "Nausea_Chance", true);
            ds_map_set(global.attribute_negative, "Pure_Damage", true);
            ds_map_set(global.attribute_negative, "Damage_Received", true);
            ds_map_set(global.attribute_negative, "Hunger", true);
            ds_map_set(global.attribute_negative, "Pain", true);
            ds_map_set(global.attribute_negative, "Thirsty", true);
            ds_map_set(global.attribute_negative, "Intoxication", true);
            ds_map_set(global.attribute_negative, "Noise_Produced", true);
            ds_map_set(global.attribute_negative, "Pain_Limit", true);
            ds_map_set(global.attribute_negative, "Pain_Change", true);
            ds_map_set(global.attribute_negative, "Cooldown_Reduction", true);
            ds_map_set(global.attribute_negative, "Hunger_Change", true);
            ds_map_set(global.attribute_negative, "Thirst_Change", true);
            ds_map_set(global.attribute_negative, "Toxicity_Change", true);
            ds_map_set(global.attribute_negative, "Poison_Damage_Self", true);
            ds_map_set(global.attribute_negative, "Fire_Damage_Self", true);
            ds_map_set(global.attribute_negative, "Caustic_Damage_Self", true);
            ds_map_set(global.attribute_negative, "Pure_Damage_Self", true);
            ds_map_set(global.attribute_negative, "Psionic_Damage_Self", true);
            ds_map_set(global.attribute_negative, "Frost_Damage_Self", true);
            ds_map_set(global.attribute_negative, "Shock_Damage_Self", true);
            ds_map_set(global.attribute_negative, "Slashing_Damage_Self", true);
            ds_map_set(global.attribute_negative, "Piercing_Damage_Self", true);
            ds_map_set(global.attribute_negative, "Blunt_Damage_Self", true);
            ds_map_set(global.attribute_negative, "Rending_Damage_Self", true);
            ds_map_set(global.attribute_negative, "Arcane_Damage_Self", true);
            ds_map_set(global.attribute_negative, "Unholy_Damage_Self", true);
            ds_map_set(global.attribute_negative, "Sacred_Damage_Self", true);
            ds_map_set(global.attribute_negative, "Skills_Energy_Cost", true);
            ds_map_set(global.attribute_negative, "Spells_Energy_Cost", true);
            ds_map_set(global.attribute_negative, "Abilities_Energy_Cost", true);
            ds_map_set(global.attribute_negative, "Swimming_Cost", true);
            ds_map_set(global.attribute_negative, "Fatigue", true);
            ds_map_set(global.attribute_negative, "Fatigue_Change", true);
            ds_map_set(global.attribute_negative, "Backfire_Damage", true);
            ds_map_set(global.attribute_negative, "Backfire_Damage_Change", true);
            ds_map_set(global.attribute_negative, "Miscast_Chance", true);
            ds_map_set(global.attribute_negative, "SP_Fluctuation", true);
            ds_map_set(global.attribute_negative, "Armor_SP_Mod", true);
            ds_map_set(global.attribute_negative, "Weapon_SP_Mod", true);
            ds_map_set(global.attribute_negative, "Food_SP_Mod", true);
            ds_map_set(global.attribute_negative, "Medicine_SP_Mod", true);
            ds_map_set(global.attribute_negative, "Valuable_SP_Mod", true);
            ds_map_set(global.attribute_negative, "Jewelry_SP_Mod", true);
            ds_map_set(global.attribute_negative, "Alcohol_SP_Mod", true);
            ds_map_set(global.attribute_negative, "Commodity_SP_Mod", true);
            ds_map_set(global.attribute_negative, "Tool_SP_Mod", true);
            ds_map_set(global.attribute_negative, "Repair_Prices", true);
            ds_map_set(global.attribute_negative, "Area_Wilderness", true);
            ds_map_set(global.attribute_negative, "Ambush_Chance", true);
            ds_map_set(global.attribute_negative, "Settlement_Restock", true);
            ds_map_set(global.attribute_negative, "caravanDispatchTime", true);
            ds_map_set(global.attribute_negative, "caravanTravelPrice", true);
            ds_map_set(global.attribute_negative, "ambushChance", true);
            global.attribute_percent_normalized = __dsDebuggerMapCreate();
            ds_map_set(global.attribute_percent_normalized, "Stock_Size", true);
            ds_map_set(global.attribute_percent_normalized, "Trade_Favorability", true);
            ds_map_set(global.attribute_percent_normalized, "SP_Fluctuation", true);
            ds_map_set(global.attribute_percent_normalized, "BP_Fluctuation", true);
            ds_map_set(global.attribute_percent_normalized, "BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Armor_SP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Armor_BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Armor_BP_Mod_Final", true);
            ds_map_set(global.attribute_percent_normalized, "Weapon_SP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Weapon_BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Weapon_BP_Mod_Final", true);
            ds_map_set(global.attribute_percent_normalized, "Food_SP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Food_BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Food_BP_Mod_Final", true);
            ds_map_set(global.attribute_percent_normalized, "Medicine_SP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Medicine_BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Medicine_BP_Mod_Final", true);
            ds_map_set(global.attribute_percent_normalized, "Valuable_SP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Valuable_BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Valuable_BP_Mod_Final", true);
            ds_map_set(global.attribute_percent_normalized, "Jewelry_SP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Jewelry_BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Jewelry_BP_Mod_Final", true);
            ds_map_set(global.attribute_percent_normalized, "Alcohol_SP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Alcohol_BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Alcohol_BP_Mod_Final", true);
            ds_map_set(global.attribute_percent_normalized, "Tool_SP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Tool_BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Tool_BP_Mod_Final", true);
            ds_map_set(global.attribute_percent_normalized, "Commodity_SP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Commodity_BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Commodity_BP_Mod_Final", true);
            ds_map_set(global.attribute_percent_normalized, "Herb_SP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Herb_BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Herb_BP_Mod_Final", true);
            ds_map_set(global.attribute_percent_normalized, "Ingredient_SP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Ingredient_BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Ingredient_BP_Mod_Final", true);
            ds_map_set(global.attribute_percent_normalized, "Drug_SP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Drug_BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Drug_BP_Mod_Final", true);
            ds_map_set(global.attribute_percent_normalized, "Treasure_SP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Treasure_BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Treasure_BP_Mod_Final", true);
            ds_map_set(global.attribute_percent_normalized, "Treatise_SP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Treatise_BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Treatise_BP_Mod_Final", true);
            ds_map_set(global.attribute_percent_normalized, "Material_SP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Material_BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Material_BP_Mod_Final", true);
            ds_map_set(global.attribute_percent_normalized, "Ammo_SP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Ammo_BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Ammo_BP_Mod_Final", true);
            ds_map_set(global.attribute_percent_normalized, "Wheat_SP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Wheat_BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Wheat_BP_Mod_Final", true);
            ds_map_set(global.attribute_percent_normalized, "Coal_SP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Coal_BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Coal_BP_Mod_Final", true);
            ds_map_set(global.attribute_percent_normalized, "Salt_SP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Salt_BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Salt_BP_Mod_Final", true);
            ds_map_set(global.attribute_percent_normalized, "Timber_SP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Timber_BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Timber_BP_Mod_Final", true);
            ds_map_set(global.attribute_percent_normalized, "Ale_SP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Ale_BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Ale_BP_Mod_Final", true);
            ds_map_set(global.attribute_percent_normalized, "Wine_SP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Wine_BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Wine_BP_Mod_Final", true);
            ds_map_set(global.attribute_percent_normalized, "Cider_SP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Cider_BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Cider_BP_Mod_Final", true);
            ds_map_set(global.attribute_percent_normalized, "Metal_SP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Metal_BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Metal_BP_Mod_Final", true);
            ds_map_set(global.attribute_percent_normalized, "Leather_SP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Leather_BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Leather_BP_Mod_Final", true);
            ds_map_set(global.attribute_percent_normalized, "Cloth_SP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Cloth_BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Cloth_BP_Mod_Final", true);
            ds_map_set(global.attribute_percent_normalized, "Wood_SP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Wood_BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Wood_BP_Mod_Final", true);
            ds_map_set(global.attribute_percent_normalized, "Gold_SP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Gold_BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Gold_BP_Mod_Final", true);
            ds_map_set(global.attribute_percent_normalized, "Silver_SP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Silver_BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Silver_BP_Mod_Final", true);
            ds_map_set(global.attribute_percent_normalized, "Gem_SP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Gem_BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Gem_BP_Mod_Final", true);
            ds_map_set(global.attribute_percent_normalized, "Beverage_SP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Beverage_BP_Mod", true);
            ds_map_set(global.attribute_percent_normalized, "Beverage_BP_Mod_Final", true);
            ds_map_set(global.attribute_percent_normalized, "Repair_Prices", true);
            global.attribute_decimals = __dsDebuggerMapCreate();
            ds_map_set(global.attribute_decimals, "Health_Restoration", 1);
            ds_map_set(global.attribute_decimals, "MP_Restoration", 1);
            ds_map_set(global.attribute_decimals, "Weapon_Damage", 1);
            ds_map_set(global.attribute_decimals, "Mainhand_Efficiency", 1);
            ds_map_set(global.attribute_decimals, "Offhand_Efficiency", 1);
            ds_map_set(global.attribute_decimals, "Magic_Power", 1);
            ds_map_set(global.attribute_decimals, "Miracle_Chance", 1);
            ds_map_set(global.attribute_decimals, "Miracle_Power", 1);
            ds_map_set(global.attribute_decimals, "Miscast_Chance", 1);
            ds_map_set(global.attribute_decimals, "Hit_Chance", 1);
            ds_map_set(global.attribute_decimals, "Armor_Piercing", 1);
            ds_map_set(global.attribute_decimals, "Spell_Armor_Piercing", 1);
            ds_map_set(global.attribute_decimals, "Bodypart_Damage", 1);
            ds_map_set(global.attribute_decimals, "Armor_Damage", 1);
            ds_map_set(global.attribute_decimals, "CRT", 1);
            ds_map_set(global.attribute_decimals, "CRTD", 1);
            ds_map_set(global.attribute_decimals, "CTA", 1);
            ds_map_set(global.attribute_decimals, "FMB", 1);
            ds_map_set(global.attribute_decimals, "Spells_Energy_Cost", 1);
            ds_map_set(global.attribute_decimals, "Skills_Energy_Cost", 1);
            ds_map_set(global.attribute_decimals, "Abilities_Energy_Cost", 1);
            ds_map_set(global.attribute_decimals, "Cooldown_Reduction", 1);
            ds_map_set(global.attribute_decimals, "Received_XP", 1);
            ds_map_set(global.attribute_decimals, "ReputationGainGlobal", 1);
            ds_map_set(global.attribute_decimals, "ReputationGainContract", 1);
            ds_map_set(global.attribute_decimals, "Bleeding_Chance", 1);
            ds_map_set(global.attribute_decimals, "Daze_Chance", 1);
            ds_map_set(global.attribute_decimals, "Stun_Chance", 1);
            ds_map_set(global.attribute_decimals, "Stagger_Chance", 1);
            ds_map_set(global.attribute_decimals, "Immob_Chance", 1);
            ds_map_set(global.attribute_decimals, "Knockback_Chance", 1);
            ds_map_set(global.attribute_decimals, "Lifesteal", 1);
            ds_map_set(global.attribute_decimals, "Manasteal", 1);
            ds_map_set(global.attribute_decimals, "EVS", 1);
            ds_map_set(global.attribute_decimals, "PRR", 1);
            ds_map_set(global.attribute_decimals, "Block_Recovery", 1);
            ds_map_set(global.attribute_decimals, "Crit_Avoid", 1);
            ds_map_set(global.attribute_decimals, "STL", 1);
            ds_map_set(global.attribute_decimals, "Noise_Produced", 1);
            ds_map_set(global.attribute_decimals, "Health_Threshold", 1);
            ds_map_set(global.attribute_decimals, "Healing_Received", 1);
            ds_map_set(global.attribute_decimals, "Fortitude", 1);
            ds_map_set(global.attribute_decimals, "Pain_Resistance", 1);
            ds_map_set(global.attribute_decimals, "Damage_Received", 1);
            ds_map_set(global.attribute_decimals, "Damage_Reflected", 1);
            ds_map_set(global.attribute_decimals, "Bleeding_Resistance", 1);
            ds_map_set(global.attribute_decimals, "Stun_Resistance", 1);
            ds_map_set(global.attribute_decimals, "Knockback_Resistance", 1);
            ds_map_set(global.attribute_decimals, "Hunger_Resistance", 1);
            ds_map_set(global.attribute_decimals, "Toxicity_Resistance", 1);
            ds_map_set(global.attribute_decimals, "Physical_Resistance", 1);
            ds_map_set(global.attribute_decimals, "Nature_Resistance", 1);
            ds_map_set(global.attribute_decimals, "Magic_Resistance", 1);
            ds_map_set(global.attribute_decimals, "Slashing_Resistance", 1);
            ds_map_set(global.attribute_decimals, "Piercing_Resistance", 1);
            ds_map_set(global.attribute_decimals, "Blunt_Resistance", 1);
            ds_map_set(global.attribute_decimals, "Rending_Resistance", 1);
            ds_map_set(global.attribute_decimals, "Fire_Resistance", 1);
            ds_map_set(global.attribute_decimals, "Poison_Resistance", 1);
            ds_map_set(global.attribute_decimals, "Frost_Resistance", 1);
            ds_map_set(global.attribute_decimals, "Shock_Resistance", 1);
            ds_map_set(global.attribute_decimals, "Caustic_Resistance", 1);
            ds_map_set(global.attribute_decimals, "Arcane_Resistance", 1);
            ds_map_set(global.attribute_decimals, "Sacred_Resistance", 1);
            ds_map_set(global.attribute_decimals, "Unholy_Resistance", 1);
            ds_map_set(global.attribute_decimals, "Psionic_Resistance", 1);
            ds_map_set(global.attribute_decimals, "Pyromantic_Power", 1);
            ds_map_set(global.attribute_decimals, "Geomantic_Power", 1);
            ds_map_set(global.attribute_decimals, "Venomantic_Power", 1);
            ds_map_set(global.attribute_decimals, "Cryomantic_Power", 1);
            ds_map_set(global.attribute_decimals, "Electromantic_Power", 1);
            ds_map_set(global.attribute_decimals, "Arcanistic_Power", 1);
            ds_map_set(global.attribute_decimals, "Astromantic_Power", 1);
            ds_map_set(global.attribute_decimals, "Psimantic_Power", 1);
            ds_map_set(global.attribute_decimals, "Chronomantic_Power", 1);
            ds_map_set(global.attribute_decimals, "BP_Mod", 1);
            ds_map_set(global.attribute_decimals, "MoraleDiet", 1);
            ds_map_set(global.attribute_decimals, "Spell_Hit_Chance", 1);
            ds_map_set(global.attribute_decimals, "Hunger_Change", 2);
            ds_map_set(global.attribute_decimals, "Thirst_Change", 2);
            ds_map_set(global.attribute_decimals, "Immunity_Change", 2);
            ds_map_set(global.attribute_decimals, "Toxicity_Change", 2);
            ds_map_set(global.attribute_decimals, "Pain_Change", 2);
            ds_map_set(global.attribute_decimals, "Fatigue_Change", 2);
            ds_map_set(global.attribute_decimals, "Morale_Change", 2);
            ds_map_set(global.attribute_decimals, "Sanity_Change", 2);
            ds_map_set(global.attribute_decimals, "SP_Mod", 2);
            ds_map_set(global.attribute_decimals, "Armor_BP_Final", 2);
            ds_map_set(global.attribute_decimals, "Weapon_BP_Final", 2);
            ds_map_set(global.attribute_decimals, "Food_BP_Final", 2);
            ds_map_set(global.attribute_decimals, "Medicine_BP_Final", 2);
            ds_map_set(global.attribute_decimals, "Valuable_BP_Final", 2);
            ds_map_set(global.attribute_decimals, "Jewelry_BP_Final", 2);
            ds_map_set(global.attribute_decimals, "Tool_BP_Final", 2);
            ds_map_set(global.attribute_decimals, "Commodity_BP_Final", 2);
            ds_map_set(global.attribute_decimals, "Herb_BP_Final", 2);
            ds_map_set(global.attribute_decimals, "Ingredient_BP_Final", 2);
            ds_map_set(global.attribute_decimals, "Drug_BP_Final", 2);
            ds_map_set(global.attribute_decimals, "Treasure_BP_Final", 2);
            ds_map_set(global.attribute_decimals, "Treatise_BP_Final", 2);
            ds_map_set(global.attribute_decimals, "Material_BP_Final", 2);
            ds_map_set(global.attribute_decimals, "Ammo_BP_Final", 2);
            ds_map_set(global.attribute_decimals, "Wheat_BP_Final", 2);
            ds_map_set(global.attribute_decimals, "Coal_BP_Final", 2);
            ds_map_set(global.attribute_decimals, "Salt_BP_Final", 2);
            ds_map_set(global.attribute_decimals, "Timber_BP_Final", 2);
            ds_map_set(global.attribute_decimals, "Ale_BP_Final", 2);
            ds_map_set(global.attribute_decimals, "Wine_BP_Final", 2);
            ds_map_set(global.attribute_decimals, "Cider_BP_Final", 2);
            ds_map_set(global.attribute_decimals, "Metal_BP_Mod", 2);
            ds_map_set(global.attribute_decimals, "Leather_BP_Mod", 2);
            ds_map_set(global.attribute_decimals, "Cloth_BP_Mod", 2);
            ds_map_set(global.attribute_decimals, "Wood_BP_Mod", 2);
            ds_map_set(global.attribute_decimals, "Gold_BP_Mod", 2);
            ds_map_set(global.attribute_decimals, "Silver_BP_Mod", 2);
            ds_map_set(global.attribute_decimals, "Gem_BP_Mod", 2);
            ds_map_set(global.attribute_decimals, "Trade_Favorability", 2);
            global.attribute_percent = __dsDebuggerMapCreate();
            scr_add_atr_percent("Block_Recovery", "Bonus_Range", "PRR", "CTA", "FMB", "CRTD", "CRT", "EVS", "VSN_Bonus", "Poisoning_Chance", "Nausea_Chance", "Damage_Received", "Lifesteal", "Manasteal", "MP_Restoration", "Damage_Returned", "Received_XP", "ReputationGainGlobal", "ReputationGainContract", "Healing_Received", "Noise_Produced", "Pain_Resistance", "Fire_Resistance", "Frost_Resistance", "Shock_Resistance", "Caustic_Resistance", "Poison_Resistance", "Arcane_Resistance", "Unholy_Resistance", "Knockback_Resistance", "Psionic_Resistance", "Weapon_Damage", "Magic_Power", "Health_Restoration", "Fortitude", "Crit_Avoid", "STL", "Hit_Chance", "Spell_Hit_Chance", "Physical_Resistance", "Magic_Resistance", "Blunt_Resistance", "Slashing_Resistance", "Piercing_Resistance", "Rending_Resistance", "Nature_Resistance", "Sacred_Resistance", "Skills_Energy_Cost", "Spells_Energy_Cost", "Abilities_Energy_Cost", "Cooldown_Reduction", "Hunger", "Thirsty", "Intoxication", "Pain", "Morale", "Sanity", "MoraleTemporary", "MoraleSituational", "MoraleDiet", "SanitySituational", "Armor_Piercing", "Spell_Armor_Piercing", "Armor_Damage", "Bodypart_Damage", "Pyromantic_Power", "Geomantic_Power", "Venomantic_Power", "Cryomantic_Power", "Arcanistic_Power", "Astromantic_Power", "Psimantic_Power", "Chronomantic_Power", "Slaying_Chance", "Bleeding_Chance", "Daze_Chance", "Stun_Chance", "Knockback_Chance", "Immob_Chance", "Immunity", "Damage_Reflected", "Bleeding_Resistance", "Stun_Resistance", "Hunger_Resistance", "Toxicity_Resistance", "Savvy", "Electromantic_Power", "Mainhand_Efficiency", "Offhand_Efficiency", "Hunger_Change", "Thirst_Change", "Toxicity_Change", "Immunity_Change", "Pain_Change", "Sanity_Change", "Morale_Change", "max_hp_res", "max_mp_res", "Stagger_Chance", "Miracle_Chance", "Miracle_Power", "Miscast_Chance", "Fatigue", "Backfire_Damage", "Backfire_Damage_Change", "Fatigue_Gain", "Condition", "Spoiling_Duration", "Food_Effects_Duration", "Fatigue_Change", "Fatigue_Gain", "Pain_Limit", "SP_Fluctuation", "BP_Fluctuation", "Trade_Favorability", "BP_Mod", "Armor_SP_Mod", "Armor_BP_Mod", "Armor_SP_Mod_Final", "Armor_BP_Mod_Final", "Weapon_SP_Mod", "Weapon_BP_Mod", "Weapon_SP_Mod_Final", "Weapon_BP_Mod_Final", "Food_SP_Mod", "Food_BP_Mod", "Food_SP_Mod_Final", "Food_BP_Mod_Final", "Medicine_SP_Mod", "Medicine_BP_Mod", "Medicine_SP_Mod_Final", "Medicine_BP_Mod_Final", "Valuable_SP_Mod", "Valuable_BP_Mod", "Valuable_SP_Mod_Final", "Valuable_BP_Mod_Final", "Jewelry_SP_Mod", "Jewelry_BP_Mod", "Jewelry_SP_Mod_Final", "Jewelry_BP_Mod_Final", "Tool_SP_Mod", "Tool_BP_Mod", "Tool_SP_Mod_Final", "Tool_BP_Mod_Final", "Commodity_SP_Mod", "Commodity_BP_Mod", "Commodity_SP_Mod_Final", "Commodity_BP_Mod_Final", "Herb_SP_Mod", "Herb_BP_Mod", "Herb_SP_Mod_Final", "Herb_BP_Mod_Final", "Ingredient_SP_Mod", "Ingredient_BP_Mod", "Ingredient_SP_Mod_Final", "Ingredient_BP_Mod_Final", "Drug_SP_Mod", "Drug_BP_Mod", "Drug_SP_Mod_Final", "Drug_BP_Mod_Final", "Treasure_SP_Mod", "Treasure_BP_Mod", "Treasure_SP_Mod_Final", "Treasure_BP_Mod_Final", "Treatise_SP_Mod", "Treatise_BP_Mod", "Treatise_SP_Mod_Final", "Treatise_BP_Mod_Final", "Material_SP_Mod", "Material_BP_Mod", "Material_SP_Mod_Final", "Material_BP_Mod_Final", "Ammo_SP_Mod", "Ammo_BP_Mod", "Ammo_SP_Mod_Final", "Ammo_BP_Mod_Final", "Alcohol_SP_Mod", "Alcohol_BP_Mod", "Alcohol_SP_Mod_Final", "Alcohol_BP_Mod_Final", "Tool_SP_Mod", "Tool_BP_Mod", "Tool_SP_Mod_Final", "Tool_BP_Mod_Final", "Wheat_SP_Mod", "Wheat_BP_Mod", "Wheat_SP_Mod_Final", "Wheat_BP_Mod_Final", "Coal_SP_Mod", "Coal_BP_Mod", "Coal_SP_Mod_Final", "Coal_BP_Mod_Final", "Salt_SP_Mod", "Salt_BP_Mod", "Salt_SP_Mod_Final", "Salt_BP_Mod_Final", "Timber_SP_Mod", "Timber_BP_Mod", "Timber_SP_Mod_Final", "Timber_BP_Mod_Final", "Ale_SP_Mod", "Ale_BP_Mod", "Ale_SP_Mod_Final", "Ale_BP_Mod_Final", "Wine_SP_Mod", "Wine_BP_Mod", "Wine_SP_Mod_Final", "Wine_BP_Mod_Final", "Cider_SP_Mod", "Cider_BP_Mod", "Cider_SP_Mod_Final", "Cider_BP_Mod_Final", "Metal_SP_Mod", "Metal_BP_Mod", "Metal_SP_Mod_Final", "Metal_BP_Mod_Final", "Leather_SP_Mod", "Leather_BP_Mod", "Leather_SP_Mod_Final", "Leather_BP_Mod_Final", "Cloth_SP_Mod", "Cloth_BP_Mod", "Cloth_SP_Mod_Final", "Cloth_BP_Mod_Final", "Wood_SP_Mod", "Wood_BP_Mod", "Wood_SP_Mod_Final", "Wood_BP_Mod_Final", "Gold_SP_Mod", "Gold_BP_Mod", "Gold_SP_Mod_Final", "Gold_BP_Mod_Final", "Silver_SP_Mod", "Silver_BP_Mod", "Silver_SP_Mod_Final", "Silver_BP_Mod_Final", "Gem_SP_Mod", "Gem_BP_Mod", "Gem_SP_Mod_Final", "Gem_BP_Mod_Final", "Repair_Prices", "Stock_Size", "Gold_Amount", "Settlement_Restock", "Area_Wilderness", "Ambush_Chance", "Contract_Deadline", "Contract_Reputation_Gain", "Contract_Reputation_Gain_Crypt", "Contract_Reputation_Gain_Catacombs", "Contract_Reputation_Gain_Bastion", "dungeonRespawnTime", "caravanRange", "caravanSpeed", "caravanDispatchTime", "caravanTravelPrice", "ambushChance", "followerStockSize");
            global.attribute_duration = __dsDebuggerListCreate();
            ds_list_add(global.attribute_duration, "Hunger_Change", "Hunger_Resistance", "Immunity_Change", "Thirst_Change", "Toxicity_Change", "Toxicity_Resistance", "Pain_Resistance", "Pain_Change", "Sanity_Change", "Morale_Change", "max_mp", "max_hp", "MP_Restoration", "Health_Restoration", "Healing_Received", "Fatigue_Change", "Fatigue_Gain", "Weapon_Damage", "Hit_Chance", "Spell_Hit_Chance", "FMB", "CRT", "CRTD", "Cooldown_Reduction", "Fortitude", "VSN", "Knockback_Resistance", "Stun_Resistance", "Bleeding_Resistance", "Physical_Resistance", "Nature_Resistance", "Magic_Resistance", "Slashing_Resistance", "Piercing_Resistance", "Blunt_Resistance", "Rending_Resistance", "Fire_Resistance", "Shock_Resistance", "Poison_Resistance", "Caustic_Resistance", "Frost_Resistance", "Arcane_Resistance", "Unholy_Resistance", "Sacred_Resistance", "Psionic_Resistance", "Received_XP", "ReputationGainGlobal", "ReputationGainContract", "MP_turn", "Magic_Power", "Pain_Limit");
            global.attribute_order_damage = __dsDebuggerListCreate();
            ds_list_add(global.attribute_order_damage, "DEF", "Slashing_Damage", "Piercing_Damage", "Blunt_Damage", "Rending_Damage", "Frost_Damage", "Shock_Damage", "Shock_DamageF", "Poison_Damage", "Fire_Damage", "Caustic_Damage", "Arcane_Damage", "Unholy_Damage", "Sacred_Damage", "Psionic_Damage", "Pure_Damage");
            global.attribute_order_damage_self = __dsDebuggerListCreate();
            ds_list_add(global.attribute_order_damage_self, "Pure_Damage_Self", "Slashing_Damage_Self", "Piercing_Damage_Self", "Blunt_Damage_Self", "Rending_Damage_Self", "Poison_Damage_Self", "Fire_Damage_Self", "Caustic_Damage_Self", "Frost_Damage_Self", "Shock_Damage_Self", "Arcane_Damage_Self", "Unholy_Damage_Self", "Sacred_Damage_Self", "Psionic_Damage_Self");
            global.attribute_order_basic_needs = __dsDebuggerListCreate();
            ds_list_add(global.attribute_order_basic_needs, "Hunger", "Hunger_Change", "Thirsty", "Thirst_Change", "Condition", "Pain", "Pain_Change", "Pain_Resistance", "Intoxication", "Toxicity_Change");
            global.attribute_order_general_resists = __dsDebuggerListCreate();
            ds_list_add(global.attribute_order_general_resists, "Physical_Resistance", "Nature_Resistance", "Magic_Resistance");
            global.attribute_order_damage_resists = __dsDebuggerListCreate();
            ds_list_add(global.attribute_order_damage_resists, "Slashing_Resistance", "Piercing_Resistance", "Blunt_Resistance", "Rending_Resistance", "Fire_Resistance", "Frost_Resistance", "Poison_Resistance", "Shock_Resistance", "Caustic_Resistance", "Arcane_Resistance", "Unholy_Resistance", "Sacred_Resistance", "Psionic_Resistance");
            global.attribute_order_effect_resists = __dsDebuggerListCreate();
            ds_list_add(global.attribute_order_effect_resists, "Bleeding_Resistance", "Stun_Resistance", "Knockback_Resistance");
            global.attribute_order_attack_modifiers = __dsDebuggerListCreate();
            ds_list_add(global.attribute_order_attack_modifiers, "Weapon_Damage", "Armor_Piercing", "Armor_Damage", "Bodypart_Damage", "Lifesteal", "Manasteal", "Rng", "Bonus_Range");
            global.attribute_order_attack_stats = __dsDebuggerListCreate();
            ds_list_add(global.attribute_order_attack_stats, "Hit_Chance", "CRT", "CRTD", "CTA", "FMB", "Mainhand_Efficiency", "Offhand_Efficiency");
            global.attribute_order_deffence_stats = __dsDebuggerListCreate();
            ds_list_add(global.attribute_order_deffence_stats, "EVS", "PRR", "Block_Power", "Block_Recovery", "Damage_Received", "Damage_Returned", "Crit_Avoid");
            global.attribute_order_effect_chances = __dsDebuggerListCreate();
            ds_list_add(global.attribute_order_effect_chances, "Bleeding_Chance", "Daze_Chance", "Stun_Chance", "Knockback_Chance", "Immob_Chance", "Stagger_Chance", "Nausea_Chance", "Poisoning_Chance");
            global.attribute_order_magic_stats = __dsDebuggerListCreate();
            ds_list_add(global.attribute_order_magic_stats, "Magic_Power", "Spell_Hit_Chance", "Spell_Armor_Piercing", "Pyromantic_Power", "Geomantic_Power", "Venomantic_Power", "Cryomantic_Power", "Electromantic_Power", "Arcanistic_Power", "Astromantic_Power", "Psimantic_Power", "Chronomantic_Power", "Miracle_Chance", "Miracle_Power", "Miscast_Chance", "Backfire_Damage", "Backfire_Damage_Change");
            global.attribute_order_health_energy = __dsDebuggerListCreate();
            ds_list_add(global.attribute_order_health_energy, "max_hp", "HP", "max_mp", "MP", "max_hp_res", "max_mp_res", "HP_turn", "MP_turn", "Health_Restoration", "Healing_Received", "Health_Threshold", "MP_Restoration", "Max_Energy_Threshold", "Fortitude");
            global.attribute_order_abilities_modifiers = __dsDebuggerListCreate();
            ds_list_add(global.attribute_order_abilities_modifiers, "Skills_Energy_Cost", "Spells_Energy_Cost", "Abilities_Energy_Cost", "Cooldown_Reduction");
            global.attribute_order_other = __dsDebuggerListCreate();
            ds_list_add(global.attribute_order_other, "Savvy", "VSN", "STL", "currentVSN", "VSN_Bonus", "Received_XP", "ReputationGainGlobal", "ReputationGainContract", "Noise_Produced", "Trade_Favorability");
            global.attribute_order_survival_resists = __dsDebuggerListCreate();
            ds_list_add(global.attribute_order_survival_resists, "Fatigue_Gain", "Toxicity_Resistance", "Hunger_Resistance", "Pain_Limit");
            global.attribute_order_survival_changes = __dsDebuggerListCreate();
            ds_list_add(global.attribute_order_survival_changes, "SanitySituational", "Sanity_Change", "MoraleSituational", "MoralTemporary", "MoraleDiet", "Morale_Change", "Fatigue", "Fatigue_Change", "Immunity", "Immunity_Change", "Swimming_Cost");
            global.attribute_order_all = __dsDebuggerListCreate();
            ds_list_add(global.attribute_order_all, global.attribute_order_damage_self, global.attribute_order_damage, global.attribute_order_basic_needs, global.attribute_order_general_resists, global.attribute_order_damage_resists, global.attribute_order_effect_resists, global.attribute_order_attack_modifiers, global.attribute_order_attack_stats, global.attribute_order_deffence_stats, global.attribute_order_effect_chances, global.attribute_order_magic_stats, global.attribute_order_health_energy, global.attribute_order_abilities_modifiers, global.attribute_order_other, global.attribute_order_survival_resists, global.attribute_order_survival_changes);
            global.attribute_order_all_without_damage = __dsDebuggerListCreate();
            ds_list_add(global.attribute_order_all_without_damage, global.attribute_order_damage_self, global.attribute_order_basic_needs, global.attribute_order_general_resists, global.attribute_order_damage_resists, global.attribute_order_effect_resists, global.attribute_order_attack_modifiers, global.attribute_order_attack_stats, global.attribute_order_deffence_stats, global.attribute_order_effect_chances, global.attribute_order_magic_stats, global.attribute_order_health_energy, global.attribute_order_abilities_modifiers, global.attribute_order_other, global.attribute_order_survival_resists, global.attribute_order_survival_changes);
        }
        
        break;
}
