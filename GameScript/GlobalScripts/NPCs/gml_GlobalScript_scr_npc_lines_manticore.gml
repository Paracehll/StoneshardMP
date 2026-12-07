function scr_npc_enchanter_brief_manticore_check()
{
    return scr_dialogue_complete("briefManticore00b") && !scr_dialogue_complete("briefManticore00a");
}

function scr_npc_enchanter_not_venemist_not_clues()
{
    return !scr_dialogue_complete("introVenemist00") && !scr_dialogue_complete("cluesManticore00_pc");
}

function scr_npc_enchanter_not_venemist_not_clues_have_book()
{
    return !scr_dialogue_complete("introVenemist00") && !scr_dialogue_complete("cluesManticore00_pc") && instance_exists(o_inv_venemist_book);
}

function scr_npc_enchanter_not_venemist_but_clues()
{
    return !scr_dialogue_complete("introVenemist00") && scr_dialogue_complete("cluesManticore00_pc");
}

function scr_npc_enchanter_start_quest()
{
    var _venemist = scr_glmap_getLocation("FuneralCave");
    var _venemist_x = _venemist.x;
    var _venemist_y = _venemist.y;
    var _is_open = scr_globaltile_get("isOpen", _venemist_x, _venemist_y);
    scr_globaltile_reset(_venemist_x, _venemist_y, 262);
    scr_globaltile_set("isOpen", _is_open, _venemist_x, _venemist_y);
    scr_quest_set_progress("questManticore", "questManticore_FindCave", 0);
    scr_close_dialog();
    scr_dialogue_complete("briefManticore00", true);
}

function scr_npc_enchanter_cluesManticore()
{
    return instance_exists(o_inv_venemist_book) && !scr_dialogue_complete("cluesManticoreRecipe00") && scr_quest_get_progress("questManticore", "questManticore_KillManticore") != 1;
}

function scr_npc_enchanter_cluesManticore_book_read()
{
    with (o_inv_venemist_book)
        return ds_map_find_value(data, "is_execute");
}

function scr_npc_enchanter_cluesManticore_complete()
{
    return scr_dialogue_complete("cluesManticoreDisenchant00_pc") && scr_dialogue_complete("cluesManticoreRecipe00_pc");
}

function scr_npc_enchanter_cluesManticore_uncomplete()
{
    return !scr_dialogue_complete("cluesManticoreDisenchant00_pc") || !scr_dialogue_complete("cluesManticoreRecipe00_pc");
}

function scr_npc_enchanter_recipeManticore_check()
{
    return ((instance_exists(o_inv_spider_eye) && !scr_dialogue_complete("recipeManticoreSpider00")) || (instance_exists(o_inv_amber) && !scr_dialogue_complete("recipeManticoreAmber00")) || (instance_exists(o_inv_mindwort) && !scr_dialogue_complete("recipeManticoreMindwort00"))) && !scr_dialogue_complete("recipeManticore00_pc") && scr_dialogue_complete("cluesManticoreRecipe00");
}

function scr_npc_enchanter_recipeManticore_check_item(arg0)
{
    return instance_exists(__asset_get_index(arg0));
}

function scr_npc_enchanter_recipeManticore_uncheck_item(arg0)
{
    return !instance_exists(__asset_get_index(arg0));
}

function scr_npc_enchanter_recipeManticore_delete_item(arg0)
{
    with (__asset_get_index(arg0))
        instance_destroy();
}

function scr_npc_enchanter_recipeManticore_all()
{
    return scr_dialogue_complete("recipeManticoreAmber00") && scr_dialogue_complete("recipeManticoreMindwort00") && scr_dialogue_complete("recipeManticoreSpider00");
}

function scr_npc_enchanter_recipeManticore_not_all()
{
    return !(scr_dialogue_complete("recipeManticoreAmber00") && scr_dialogue_complete("recipeManticoreMindwort00") && scr_dialogue_complete("recipeManticoreSpider00"));
}

function scr_npc_enchanter_recipeManticore_amber_exist()
{
    return instance_exists(o_inv_amber) && !scr_dialogue_complete("recipeManticoreAmber00");
}

function scr_npc_enchanter_recipeManticore_amber()
{
    scr_dialogue_complete("recipeManticoreAmber00", 1);
    
    with (o_inv_amber)
    {
        instance_destroy();
        break;
    }
}

function scr_npc_enchanter_recipeManticore_mindwort_exist()
{
    return instance_exists(o_inv_mindwort) && !scr_dialogue_complete("recipeManticoreMindwort00");
}

function scr_npc_enchanter_recipeManticore_mindwort()
{
    scr_dialogue_complete("recipeManticoreMindwort00", 1);
    
    with (o_inv_mindwort)
    {
        instance_destroy();
        break;
    }
}

function scr_npc_enchanter_recipeManticore_spider_exist()
{
    return instance_exists(o_inv_spider_eye) && !scr_dialogue_complete("recipeManticoreSpider00");
}

function scr_npc_enchanter_recipeManticore_spider()
{
    scr_dialogue_complete("recipeManticoreSpider00", 1);
    
    with (o_inv_spider_eye)
    {
        instance_destroy();
        break;
    }
}

function scr_npc_enchanter_recipeManticore_leave_tavern()
{
    scr_dialogue_complete("recipeManticore00_pc", true);
    scr_close_dialog();
    
    with (o_cutscene_controller)
        event_user(0);
    
    with (instance_create_depth(x, y, 0, o_npc_walk_controller))
    {
        owner = 1529;
        target = 140223;
        completion_callback = scr_npc_enchante_leave;
        
        with (owner)
        {
            var _target = 140231;
            scr_change_coordinat(_target.x + 13, _target.y + 13);
            scr_npc_set_global_info("npc_place", "street");
        }
    }
}

function scr_npc_enchante_leave()
{
    with (o_npc_lowcrey)
    {
        scr_invis_enable_npc();
        scr_npc_set_global_info("is_quest", true);
    }
    
    with (o_cutscene_controller)
        event_user(1);
}

function scr_npc_enchanter_recipeManticore_on_street_open_door()
{
    with (o_cutscene_controller)
        event_user(0);
    
    with (instance_create_depth(x, y, 0, o_npc_walk_controller))
    {
        owner = 1529;
        target = 139813;
        completion_callback = scr_npc_enchanter_recipeManticore_on_street_open_door1;
    }
}

function scr_npc_enchanter_recipeManticore_on_street_check_walking()
{
    with (o_npc_lowcrey)
    {
        if (sprite_index != s_npc_enchanter_waitingoutside)
        {
            if (is_array(target_array) && array_length(target_array) && target_array[0] == 139814)
                return true;
        }
    }
    
    return false;
}

function scr_npc_enchanter_recipeManticore_on_street_open_door1()
{
    with (o_npc_lowcrey)
        scr_npc_change_animation(15243);
    
    with (139937)
        image_xscale = 1;
    
    with (o_WillowInnCellarDoor)
    {
        image_speed = 1;
        scr_audio_play_at(123);
    }
}

function scr_npc_enchanter_recipeManticore_on_street()
{
    scr_close_dialog();
    scr_npc_enchante_leave();
    
    with (o_npc_lowcrey)
        scr_npc_set_global_info("npc_place", "lab");
}

function scr_npc_enchanter_recipeManticore_in_lab1()
{
    scr_close_dialog();
    
    with (o_npc_lowcrey)
        target_array = [211503, 211503, 211503, 211503];
    
    var _timestamp = scr_timeGetTimestamp();
    
    if (scr_quest_get_progress("questManticore", "questManticore_ElixirWait") < 0)
    {
        scr_quest_set_progress("questManticore", "questManticore_ElixirWait", 0);
        scr_quest_set_timestamp("questManticore", _timestamp);
    }
}

function scr_npc_enchanter_recipeManticore_in_lab2()
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        scr_inventory_add_item(37);
    
    scr_close_dialog();
    scr_quest_set_progress("questManticore", "questManticore_ElixirWait", 1);
    scr_quest_set_progress("questManticore", "questManticore_TakeElixir", 1);
    
    with (o_npc_lowcrey)
        target_array = [211506, 211506, 211506, 211506];
}

function scr_npc_enchanter_EarlyTurn_check()
{
    return instance_exists(o_inv_bone_cradle) && scr_quest_get_progress("questManticore", "questManticore_BringCradle02") == 0 && !scr_quest_get_complete("questManticore");
}

function scr_npc_enchanter_LateTurn_check()
{
    return instance_exists(o_inv_bone_cradle) && scr_dialogue_complete("rewardManticoreReject_pc");
}

function scr_npc_enchanter_rewardManticoreReject()
{
    scr_dialogue_complete("rewardManticoreReject_pc", true);
    scr_npc_enchanter_rewardManticore_3();
    scr_dialogue_complete("rewardManticore00", true);
}

function scr_npc_enchanter_rewardManticoreNoCradle()
{
    scr_dialogue_complete("rewardManticoreNoCradle01", true);
    scr_npc_enchanter_rewardManticore_3();
    scr_close_dialog();
    scr_dialogue_complete("rewardManticore00", true);
}

function scr_npc_enchanter_rewardManticore()
{
    if (scr_quest_get_progress("questManticore", "questManticore_BringCradle02") != -1)
        scr_quest_set_progress("questManticore", "questManticore_BringCradle02", 1);
    
    if (!scr_dialogue_complete("introVenemist00"))
        scr_npc_enchanter_rewardManticore_1();
    else
        scr_npc_enchanter_rewardManticore_2();
}

function scr_npc_enchanter_rewardManticore_1()
{
    scr_quest_set_progress("questManticore", "questManticore_BringCradle", 1);
    scr_quest_set_complete("questManticore");
    scr_delete_item(2811);
    
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
    {
        scr_inventory_add_item(2920);
        
        repeat (2)
        {
            with (scr_inventory_add_item(4774))
                scr_container_add_gold(2000);
        }
    }
    
    var _town = scr_glmap_getLocation("RottenWillow");
    var _town_x = _town.x;
    var _town_y = _town.y;
    var _reputation = scr_globaltile_reputation_calc(1500);
    scr_globaltile_reputation_update(_reputation, _town_x, _town_y);
    scr_globaltile_reputation_log(scr_settlementReputationLogCreate("quest", _reputation, "N/A", "questManticore"), _town_x, _town_y);
    scr_close_dialog();
}

function scr_npc_enchanter_rewardManticore_2()
{
    scr_quest_set_progress("questManticore", "questManticore_BringCradle", 1);
    scr_quest_set_complete("questManticore");
    scr_delete_item(2811);
    
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
    {
        scr_inventory_add_item(2920);
        
        repeat (3)
        {
            with (scr_inventory_add_item(4774))
                scr_container_add_gold(2000);
        }
    }
    
    var _town = scr_glmap_getLocation("RottenWillow");
    var _town_x = _town.x;
    var _town_y = _town.y;
    var _reputation = scr_globaltile_reputation_calc(2000);
    scr_globaltile_reputation_update(_reputation, _town_x, _town_y);
    scr_globaltile_reputation_log(scr_settlementReputationLogCreate("quest", _reputation, "N/A", "questManticore"), _town_x, _town_y);
    scr_close_dialog();
}

function scr_npc_enchanter_rewardManticore_3(arg0 = false)
{
    scr_dialogue_complete("rewardManticore00", true);
    var _town = scr_glmap_getLocation("RottenWillow");
    var _town_x = _town.x;
    var _town_y = _town.y;
    var _reputation = scr_globaltile_reputation_calc(-1500);
    scr_globaltile_reputation_update(_reputation, _town_x, _town_y);
    scr_globaltile_reputation_log(scr_settlementReputationLogCreate("questFail", _reputation, "N/A", "questManticore"), _town_x, _town_y);
    scr_dialogue_complete("lowcreyLoot01pc", 1);
    scr_quest_set_progress("questManticore", "questManticore_BringCradle", -2);
    scr_quest_set_complete("questManticore");
    scr_dialogue_complete("rewardManticoreReject_pc", true);
    
    if (instance_exists(o_dialogue))
        scr_close_dialog();
}

function scr_npc_enchanter_rewardManticore_4()
{
    var _town = scr_glmap_getLocation("RottenWillow");
    var _reputation = scr_globaltile_reputation_calc(1500);
    scr_globaltile_reputation_update(_reputation, _town.x, _town.y);
    scr_globaltile_reputation_log(scr_settlementReputationLogCreate("dialogue", _reputation), _town.x, _town.y);
    scr_dialogue_complete("lowcreyLoot01pc", 0);
    scr_close_dialog();
    scr_delete_item(2811);
    scr_dialogue_complete("rewardManticore00", true);
    scr_quest_set_progress("questManticore", "questManticore_BringCradle02", 1);
}

function scr_npc_enchanter_rewardManticore_5()
{
    scr_dialogue_complete("lowcreyLoot01pc", 0);
    scr_quest_set_progress("questManticore", "questManticore_BringCradle02", 0);
    scr_quest_set_progress("questManticore", "questManticore_BringCradle", -2);
    scr_close_dialog();
    var _timestamp = scr_timeGetTimestamp();
    scr_quest_set_timestamp("questManticore", _timestamp);
    scr_dialogue_complete("rewardManticore00", true);
}

function scr_npc_manticore_start_dialogue()
{
    with (o_manticore)
        scr_dialogue_start("boss_manticore");
}

function scr_npc_manticore_start_fight()
{
    scr_close_dialog();
    
    if (scr_quest_get_started("questManticore"))
    {
        scr_quest_set_progress("questManticore", "questManticore_ExploreCave", 1);
        scr_quest_set_progress("questManticore", "questManticore_KillManticore", 0);
    }
    
    with (o_manticore)
        scr_agred(100);
}

function scr_npc_manticore_start_dialogue_on_death()
{
    with (o_manticore)
    {
        if (manticoreDeathType == 7941)
            scr_dialogue_start("boss_manticore_transform");
        else
            scr_npc_manticore_on_death_1();
    }
}

function scr_npc_manticore_on_death_1()
{
    scr_close_dialog();
    
    with (o_manticorecavedoor)
        event_user(5);
    
    if (scr_quest_get_started("questManticore"))
    {
        scr_quest_set_progress("questManticore", "questManticore_KillManticore", 1);
        scr_quest_set_progress("questManticore", "questManticore_TakeCradle", 0);
        
        with (o_loot_bone_cradle)
            instance_destroy(animation);
    }
}

function scr_npc_manticore_on_death_2()
{
    scr_close_dialog();
    
    with (o_manticorecavedoor)
        event_user(5);
    
    if (scr_quest_get_started("questManticore"))
    {
        scr_quest_set_progress("questManticore", "questManticore_KillManticore", 1);
        scr_quest_set_progress("questManticore", "questManticore_TakeCradle", 0);
        
        with (o_loot_bone_cradle)
            instance_destroy(animation);
    }
}

function scr_npc_venimist_start_dialogue()
{
    if (instance_exists(o_player))
    {
        with (o_npc_venemist_cave)
            scr_dialogue_start();
    }
    
    scr_dialogue_complete("introVenemist00", 1);
}

function scr_npc_venimist_close_dialogue()
{
    with (o_npc_venemist_cave)
    {
        scr_npc_change_animation(13772);
        scr_setside(5376);
        
        with (npc_target)
            npc_sprite = 13772;
    }
    
    scr_close_dialog();
}

function scr_npc_venemist_give_beer()
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        scr_inventory_add_item(5210);
}

function scr_npc_venemist_give_amulet()
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        scr_inventory_add_weapon("Venemist Talisman");
}

function scr_npc_venemist_give_rumor()
{
    with (o_npc_venemist_brynn)
    {
        rumor_id = scr_rumors_choose("Catacombs", 999, true);
        
        if (!is_string(rumor_id))
            break;
        
        var _text_count = string_digits(rumor_id);
        var _text;
        
        if (_text_count == "1" || string_length(_text_count) == 0)
        {
            _text = scr_npc_dialogue_line_get(rumor_id, true);
        }
        else
        {
            var _count = real(_text_count);
            rumor_id = string_replace(rumor_id, _text_count, string(irandom_range(1, _count)));
            _text = scr_npc_dialogue_line_get(rumor_id, true);
        }
        
        if (!__is_undefined(_text))
            ds_list_insert(news_list, 0, _text);
        else
            ds_list_insert(news_list, 0, string(rumor_id) + " not found");
        
        scr_rumors_open(id);
    }
    
    scr_dialogue_complete("venemist_reward", 1);
    scr_close_dialog();
}

function scr_npc_venemist_check_situation_flag(arg0)
{
    var _village = scr_glmap_getLocation("RottenWillow");
    var _willow_situation = scr_globaltile_situation_exists("occultConsilium", _village.x, _village.y);
    
    if (arg0)
    {
        if (_willow_situation || !scr_quest_get_complete("questManticore"))
            scr_dialogue_complete("__flag_venemistsituation_flag", true);
    }
    else if (scr_dialogue_complete("__flag_venemistsituation_flag"))
    {
        if (_willow_situation || !scr_quest_get_complete("questManticore"))
            return true;
        
        scr_dialogue_complete("__flag_venemistsituation_flag", false);
    }
    
    return false;
}
