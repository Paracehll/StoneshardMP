function scr_ds_init()
{
    global.instancesList = __dsDebuggerListCreate();
    global.item_buffer = __dsDebuggerListCreate();
    scr_rumors_init();
    scr_trade_category_init();
    global.onUnitEffectLanternMaskExceptionsList = __dsDebuggerListCreate();
    ds_list_add(global.onUnitEffectLanternMaskExceptionsList, "Kalkan", "Reinforced Kalkan", "Orient Shield", "Skadian Shield", "Kite Shield", "Huskarl Shield", "Crow Heater Shield", "Long Shield", "Uroboros Shield", "Aldian Shield", "Nomad Adarga", "Rider Shield", "Squire Shield", "Skirmisher Shield", "Knightly Shield", "Beast Slayer Shield", "Joust Shield", "Footman Shield", "Assault Shield", "Sun Shield", "Guardian Shield", "Nistrian Shield", "Tower Shield A", "Tower Shield B", "Brynn Pavesa", "Orient Tower Shield");
    global.caravanUpgradesBasicList = __dsDebuggerListCreate();
    ds_list_add(global.caravanUpgradesBasicList, "Firepit", "Tent1", "Horses1", "Wheels1", "Chest1");
    var _presetsRoomsNamesMap = scr_presets_rooms_names_collect();
    global.presets_map_encounter = scr_presets_init(scr_preset_encounter, _presetsRoomsNamesMap);
    global.presets_map_dungeon = __dsDebuggerMapCreate();
    var _dungeonPresetsScriptsArray = [scr_preset_crypt_1, scr_preset_bastion_1, scr_preset_catacombs, scr_preset_prologue, scr_preset_caves];
    var _dungeonPresetsScriptsArrayLength = array_length(_dungeonPresetsScriptsArray);
    
    for (var _i = 0; _i < _dungeonPresetsScriptsArrayLength; _i++)
    {
        var _dungeonPresetsMap = scr_presets_init(_dungeonPresetsScriptsArray[_i], _presetsRoomsNamesMap);
        var _dungeonPresetsMapKeysArray = ds_map_keys_to_array(_dungeonPresetsMap);
        var _dungeonPresetsMapKeysArrayLength = array_length(_dungeonPresetsMapKeysArray);
        
        for (var _j = 0; _j < _dungeonPresetsMapKeysArrayLength; _j++)
        {
            var _dungeonPresetKey = _dungeonPresetsMapKeysArray[_j];
            var _dungeonPresetMap = ds_map_find_value(_dungeonPresetsMap, _dungeonPresetKey);
            ds_map_add_map(global.presets_map_dungeon, _dungeonPresetKey, _dungeonPresetMap);
            ds_map_delete(_dungeonPresetsMap, _dungeonPresetKey);
        }
        
        _dungeonPresetsMap = __dsDebuggerMapDestroy(_dungeonPresetsMap);
    }
    
    __dsDebuggerMapDestroy(_presetsRoomsNamesMap);
    global.keytag_map = __dsDebuggerMapCreate();
    ds_map_add(global.keytag_map, "UP", 0);
    ds_map_add(global.keytag_map, "DOWN", 1);
    ds_map_add(global.keytag_map, "LEFT", 2);
    ds_map_add(global.keytag_map, "RIGHT", 3);
    ds_map_add(global.keytag_map, "ULEFT", 4);
    ds_map_add(global.keytag_map, "URIGHT", 5);
    ds_map_add(global.keytag_map, "DLEFT", 6);
    ds_map_add(global.keytag_map, "DRIGHT", 7);
    ds_map_add(global.keytag_map, "SKIP_TURN", 8);
    ds_map_add(global.keytag_map, "GET_ALL", 9);
    ds_map_add(global.keytag_map, "INTERRACT_MODE", 10);
    ds_map_add(global.keytag_map, "SWITCH_WEAPON", 11);
    ds_map_add(global.keytag_map, "ATTACK_MODE", 12);
    ds_map_add(global.keytag_map, "INVENTORY", 13);
    ds_map_add(global.keytag_map, "SHOW_LOOT", 14);
    ds_map_add(global.keytag_map, "CHARACTER_MENU", 15);
    ds_map_add(global.keytag_map, "SKILLS_MENU", 16);
    ds_map_add(global.keytag_map, "ATTITUDES_MENU", 17);
    ds_map_add(global.keytag_map, "REST_MODE", 18);
    ds_map_add(global.keytag_map, "OPEN_JOURNAL", 20);
    ds_map_add(global.keytag_map, "OPEN_MAP", 21);
    ds_map_add(global.keytag_map, "SWITCH_AMMO", 22);
    ds_map_add(global.keytag_map, "SKILLS_UP", 23);
    ds_map_add(global.keytag_map, "SKILLS_DOWN", 24);
    global.books = __dsDebuggerListCreate();
    ds_list_add(global.books, 1, 2, 3, 4, 5, 6);
    global.debuffs = __dsDebuggerListCreate();
    ds_list_add(global.debuffs, 5967, 6057, 6102, 6107, 6108, 6111, 6114, 6118);
    global.customizationAnchors = __dsDebuggerMapCreate();
    ds_map_add(global.customizationAnchors, 3459, [25, 34]);
    ds_map_add(global.customizationAnchors, 3463, [25, 34]);
    ds_map_add(global.customizationAnchors, 3465, [25, 34]);
    ds_map_add(global.customizationAnchors, 3474, [25, 34]);
    ds_map_add(global.customizationAnchors, 3475, [28, 34]);
    ds_map_add(global.customizationAnchors, 3483, [29, 34]);
    ds_map_add(global.customizationAnchors, 3482, [28, 34]);
    ds_map_add(global.customizationAnchors, 3476, [28, 34]);
    ds_map_add(global.customizationAnchors, 3493, [29, 34]);
    ds_map_add(global.customizationAnchors, 3477, [29, 34]);
    ds_map_add(global.customizationAnchors, 3470, [29, 34]);
    ds_map_add(global.customizationAnchors, 3466, [29, 34]);
    ds_map_add(global.customizationAnchors, 3347, [24, 34]);
    ds_map_add(global.customizationAnchors, 3348, [24, 34]);
    ds_map_add(global.customizationAnchors, 3351, [24, 34]);
    ds_map_add(global.customizationAnchors, 3353, [24, 34]);
    ds_map_add(global.customizationAnchors, 16839, [29, 34]);
    ds_map_add(global.customizationAnchors, 8288, [25, 34]);
    scr_spritesCustomOriginsMapInit();
    global.unitTextIndicatorMap = __dsDebuggerMapCreate();
    global.missleData = __dsDebuggerMapCreate();
    ds_map_add(global.missleData, "o_inv_arrows", [12283, 5298, -4, -4, 4548]);
    ds_map_add(global.missleData, "o_inv_bodkin_arrows", [4795, 5299, -4, -4, 4550]);
    ds_map_add(global.missleData, "o_inv_broadhead_arrows", [4791, 5300, -4, -4, 4549]);
    ds_map_add(global.missleData, "o_inv_ammo_stone", [10279, 7620, -4, -4, 7620]);
    ds_map_add(global.missleData, "o_inv_ammo_metal", [16480, 2751, -4, -4, 2751]);
    ds_map_add(global.missleData, "o_inv_ammo_bullet", [8758, 1939, -4, -4, 1939]);
    var _bodkin_boltsMap = __dsDebuggerMapCreate();
    ds_map_add(_bodkin_boltsMap, "Weapon_Damage", -20);
    ds_map_add(_bodkin_boltsMap, "Armor_Piercing", 20);
    ds_map_add(_bodkin_boltsMap, "Hit_Chance", 10);
    var _broadhead_boltsMap = __dsDebuggerMapCreate();
    ds_map_add(_broadhead_boltsMap, "Weapon_Damage", 10);
    ds_map_add(_broadhead_boltsMap, "Bodypart_Damage", 25);
    ds_map_add(_broadhead_boltsMap, "Armor_Piercing", -15);
    ds_map_add(_broadhead_boltsMap, "Hit_Chance", -10);
    ds_map_add(global.missleData, "o_inv_leafshaped_bolts", [4789, 5302, __dsDebuggerMapCreate(), 6384, 4552]);
    ds_map_add(global.missleData, "o_inv_bodkin_bolts", [4796, 5301, _bodkin_boltsMap, 6383, 4558]);
    ds_map_add(global.missleData, "o_inv_broadhead_bolts", [4794, 5303, _broadhead_boltsMap, 6382, 4553]);
    global.biomeControllerMap = __dsDebuggerMapCreate();
    ds_map_add(global.biomeControllerMap, 35, 4006);
    ds_map_add(global.biomeControllerMap, 36, 4008);
    ds_map_add(global.biomeControllerMap, 38, 4013);
    ds_map_add(global.biomeControllerMap, 30, 4004);
    ds_map_add(global.biomeControllerMap, 32, 4014);
    ds_map_add(global.biomeControllerMap, 34, 4016);
    ds_map_add(global.biomeControllerMap, 31, 4007);
    ds_map_add(global.biomeControllerMap, 37, 4009);
    ds_map_add(global.biomeControllerMap, 33, 4010);
    global.debugTile = false;
    global.nomobs = false;
    global.debugQuest = false;
    global.body_parts = 
    {
        head: 
        {
            def: "Head_DEF",
            item: 4790,
            resist: "Head",
            name_humanoid: "head",
            name_animal: "head",
            name_ungulate: "head",
            name_bird: "head",
            name_insectoid: "head",
            name_limbless: "head",
            log_humanoid: "logHead",
            log_animal: "logHead",
            log_ungulate: "logHead",
            log_bird: "logHead",
            log_insectoid: "logHead",
            log_limbless: "logHead",
            wound1_sprite_humanoid: 6472,
            wound2_sprite_humanoid: 6474,
            wound3_sprite_humanoid: 6475,
            wound1_sprite_animal: 6450,
            wound2_sprite_animal: 6452,
            wound3_sprite_animal: 6455,
            wound1_sprite_ungulate: 6450,
            wound2_sprite_ungulate: 6452,
            wound3_sprite_ungulate: 6455,
            wound1_sprite_bird: 6450,
            wound2_sprite_bird: 6452,
            wound3_sprite_bird: 6455,
            wound1_sprite_insectoid: 16064,
            wound2_sprite_insectoid: 6473,
            wound3_sprite_insectoid: 15998,
            wound1_sprite_limbless: 16064,
            wound2_sprite_limbless: 6473,
            wound3_sprite_limbless: 15998
        },
        tors: 
        {
            def: "Body_DEF",
            item: 4784,
            resist: "Tors",
            name_humanoid: "torso",
            name_animal: "torso",
            name_ungulate: "torso",
            name_bird: "torso",
            name_insectoid: "torso",
            name_limbless: "body",
            log_humanoid: "logTorso",
            log_animal: "logTorso",
            log_ungulate: "logTorso",
            log_bird: "logTorso",
            log_insectoid: "logTorso",
            log_limbless: "logBody",
            wound1_sprite_humanoid: 6477,
            wound2_sprite_humanoid: 6478,
            wound3_sprite_humanoid: 6479,
            wound1_sprite_animal: 6457,
            wound2_sprite_animal: 6458,
            wound3_sprite_animal: 6459,
            wound1_sprite_ungulate: 6457,
            wound2_sprite_ungulate: 6458,
            wound3_sprite_ungulate: 6459,
            wound1_sprite_bird: 6457,
            wound2_sprite_bird: 6458,
            wound3_sprite_bird: 6459,
            wound1_sprite_insectoid: 15041,
            wound2_sprite_insectoid: 7866,
            wound3_sprite_insectoid: 5801,
            wound1_sprite_limbless: 14079,
            wound2_sprite_limbless: 7680,
            wound3_sprite_limbless: 13364
        },
        lhand: 
        {
            def: "Arms_DEF",
            item: 4787,
            resist: "Hands",
            name_humanoid: "hand",
            name_animal: "frontPaw",
            name_ungulate: "frontHoof",
            name_bird: "wing",
            name_insectoid: "frontPaw",
            name_limbless: "frontPaw",
            log_humanoid: "logArm",
            log_animal: "logFrontPaw",
            log_ungulate: "logFrontHoof",
            log_bird: "logWing",
            log_insectoid: "logFrontPaw",
            log_limbless: "logFrontPaw",
            wound1_sprite_humanoid: 6461,
            wound2_sprite_humanoid: 6463,
            wound3_sprite_humanoid: 6464,
            wound1_sprite_animal: 6446,
            wound2_sprite_animal: 6447,
            wound3_sprite_animal: 6448,
            wound1_sprite_ungulate: 3779,
            wound2_sprite_ungulate: 3430,
            wound3_sprite_ungulate: 358,
            wound1_sprite_bird: 3994,
            wound2_sprite_bird: 16467,
            wound3_sprite_bird: 1860,
            wound1_sprite_insectoid: 6389,
            wound2_sprite_insectoid: 15571,
            wound3_sprite_insectoid: 15255,
            wound1_sprite_limbless: 6389,
            wound2_sprite_limbless: 15571,
            wound3_sprite_limbless: 15255
        },
        rhand: 
        {
            def: "Arms_DEF",
            item: 4787,
            resist: "Hands",
            name_humanoid: "hand",
            name_animal: "frontPaw",
            name_ungulate: "frontHoof",
            name_bird: "wing",
            name_insectoid: "frontPaw",
            name_limbless: "frontPaw",
            log_humanoid: "logArm",
            log_animal: "logFrontPaw",
            log_ungulate: "logFrontHoof",
            log_bird: "logWing",
            log_insectoid: "logFrontPaw",
            log_limbless: "logFrontPaw",
            wound1_sprite_humanoid: 6461,
            wound2_sprite_humanoid: 6463,
            wound3_sprite_humanoid: 6464,
            wound1_sprite_animal: 6446,
            wound2_sprite_animal: 6447,
            wound3_sprite_animal: 6448,
            wound1_sprite_ungulate: 3779,
            wound2_sprite_ungulate: 3430,
            wound3_sprite_ungulate: 358,
            wound1_sprite_bird: 3994,
            wound2_sprite_bird: 16467,
            wound3_sprite_bird: 1860,
            wound1_sprite_insectoid: 6389,
            wound2_sprite_insectoid: 15571,
            wound3_sprite_insectoid: 15255,
            wound1_sprite_limbless: 6389,
            wound2_sprite_limbless: 15571,
            wound3_sprite_limbless: 15255
        },
        legs: 
        {
            def: "Legs_DEF",
            item: 4786,
            resist: "Legs",
            name_humanoid: "leg",
            name_animal: "backPaw",
            name_ungulate: "backHoof",
            name_bird: "leg",
            name_insectoid: "backPaw",
            name_limbless: "backPaw",
            log_humanoid: "logLeg",
            log_animal: "logBackPaw",
            log_ungulate: "logBackHoof",
            log_bird: "logLeg",
            log_insectoid: "logBackPaw",
            log_limbless: "logBackPaw",
            wound1_sprite_humanoid: 6465,
            wound2_sprite_humanoid: 6467,
            wound3_sprite_humanoid: 6471,
            wound1_sprite_animal: 6446,
            wound2_sprite_animal: 6447,
            wound3_sprite_animal: 6448,
            wound1_sprite_ungulate: 3779,
            wound2_sprite_ungulate: 3430,
            wound3_sprite_ungulate: 358,
            wound1_sprite_bird: 6446,
            wound2_sprite_bird: 6447,
            wound3_sprite_bird: 6448,
            wound1_sprite_insectoid: 6389,
            wound2_sprite_insectoid: 15571,
            wound3_sprite_insectoid: 15255,
            wound1_sprite_limbless: 6389,
            wound2_sprite_limbless: 15571,
            wound3_sprite_limbless: 15255
        },
        rlegs: 
        {
            def: "Legs_DEF",
            item: 4786,
            resist: "Legs",
            name_humanoid: "leg",
            name_animal: "backPaw",
            name_ungulate: "backHoof",
            name_bird: "leg",
            name_insectoid: "backPaw",
            name_limbless: "backPaw",
            log_humanoid: "logLeg",
            log_animal: "logBackPaw",
            log_ungulate: "logBackHoof",
            log_bird: "logLeg",
            log_insectoid: "logBackPaw",
            log_limbless: "logBackPaw",
            wound1_sprite_humanoid: 6465,
            wound2_sprite_humanoid: 6467,
            wound3_sprite_humanoid: 6471,
            wound1_sprite_animal: 6446,
            wound2_sprite_animal: 6447,
            wound3_sprite_animal: 6448,
            wound1_sprite_ungulate: 3779,
            wound2_sprite_ungulate: 3430,
            wound3_sprite_ungulate: 358,
            wound1_sprite_bird: 6446,
            wound2_sprite_bird: 6447,
            wound3_sprite_bird: 6448,
            wound1_sprite_insectoid: 6389,
            wound2_sprite_insectoid: 15571,
            wound3_sprite_insectoid: 15255,
            wound1_sprite_limbless: 6389,
            wound2_sprite_limbless: 15571,
            wound3_sprite_limbless: 15255
        }
    };
}
