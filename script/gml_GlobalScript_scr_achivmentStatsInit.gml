function scr_achivmentStatsInit()
{
    ds_map_add(global.characterDataMap, "Trapmaker's_Art", 5);
    ds_map_add(global.characterDataMap, "TombRaiderGraves", 20);
    ds_map_add(global.characterDataMap, "TombRaiderSecret", 1);
    ds_map_add(global.characterDataMap, "TombRaiderTombs", 10);
    ds_map_add(global.characterDataMap, "That_Belongs_In_A_Museum", 5);
    ds_map_add(global.characterDataMap, "Fetch_This!", 5);
    ds_map_add(global.characterDataMap, "Around_Aldor", 0);
    var _stateList = __dsDebuggerListCreate();
    ds_list_add(_stateList, "o_state_optimism", "o_state_heroism", "o_state_secondwind", "o_state_catharsis", "o_state_megalomania", "o_state_irrationality", "o_state_frenzy", "o_state_deathwish", "o_state_paranoia", "o_state_anxiety", "o_state_pessimism");
    ds_map_add_list(global.characterDataMap, "Ups_and_Downs", _stateList);
    var _peltList = __dsDebuggerListCreate();
    ds_list_add(_peltList, "o_loot_hide_snake", "o_loot_hide_rabbit01", "o_loot_hide_squirrel", "o_loot_hide_boar", "o_loot_hide_wolf", "o_loot_hide_deer", "o_loot_hide_moose", "o_loot_hide_bison", "o_loot_hide_saiga", "o_loot_hide_fox", "o_loot_hide_bear", "o_loot_hide_troll", "o_loot_hide_wardog01", "o_loot_hide_gulon", "o_loot_hide_youngtroll", "o_loot_hide_ghoul");
    ds_map_add_list(global.characterDataMap, "Master_Tracker", _peltList);
    var _drinkList = __dsDebuggerListCreate();
    ds_list_add(_drinkList, "o_inv_ale", "o_inv_wine", "o_inv_wine1", "o_inv_wine2", "o_inv_mead", "o_inv_spirit", "o_inv_brandy", "o_inv_abasa");
    ds_map_add_list(global.characterDataMap, "Drink_And_Be_Merry!", _drinkList);
    ds_map_add(global.characterDataMap, "Theory_&_Praxis_Treatise", 0);
    ds_map_add(global.characterDataMap, "Theory_&_Praxis_Skills", 0);
    var _comm_list = __dsDebuggerListCreate();
    ds_list_add(_comm_list, "o_inv_comm_ale", "o_inv_comm_wine", "o_inv_comm_cider", "o_inv_comm_timber", "o_inv_comm_coal", "o_inv_comm_salt", "o_inv_comm_wheat");
    ds_map_add_list(global.characterDataMap, "Travelling_Salesman_Commodity", _comm_list);
    var _village_list = __dsDebuggerListCreate();
    ds_list_add(_village_list, "Osbrook", "Mannshire", "Denbrie", "RottenWillow", "Brynn");
    ds_map_add_list(global.characterDataMap, "Travelling_Salesman_Village", _village_list);
    ds_map_add(global.characterDataMap, "Travelling_Salesman_Money", 0);
}
