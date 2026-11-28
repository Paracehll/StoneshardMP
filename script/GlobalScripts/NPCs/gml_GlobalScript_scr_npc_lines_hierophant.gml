function scr_npc_printer_check_dialogue()
{
    return scr_dialogue_complete("printerPoliticsArno00") && scr_dialogue_complete("printerPoliticsDenvar00");
}

function scr_npc_printer_check_book_info()
{
    return scr_dialogue_complete("terInfo00") && scr_dialogue_uncomplete("printerBooks00_pc");
}

function scr_npc_hierophant_bless_check()
{
    return scr_atr("raceKey") != "Dwarf" && !scr_instance_exists_in_list(6059, o_player.buffs);
}

function scr_npc_hierophant_dwarf()
{
    return scr_atr("raceKey") == "Dwarf" && scr_dialogue_uncomplete("hierophantAbandonedDwarf00");
}

function scr_npc_hierophant_check_dialogue()
{
    if (scr_atr("raceKey") == "Dwarf")
        return scr_dialogue_complete("hierophantPlague00") && scr_dialogue_complete("hierophantAbandoned00") && scr_dialogue_complete("hierophantAbandonedDwarf00");
    else
        return scr_dialogue_complete("hierophantPlague00") && scr_dialogue_complete("hierophantAbandoned00");
}

function scr_npc_hierophant_bless()
{
    scr_effect_create(6059, 2880);
}

function scr_npc_drunk_zadok_check_phase()
{
    return (scr_quest_get_progress("questGuinnelAnswers", "GuinnelAnswers_MoveToCamp") >= 0 || scr_quest_get_complete("questGuinnelAnswers")) && !scr_dialogue_complete("drunkardGuinnelHouse00a");
}

function scr_npc_alchemist_check_phase()
{
    return (scr_quest_get_progress("questGuinnelAnswers", "GuinnelAnswers_SearchLab") >= 0 || scr_quest_get_complete("questGuinnelAnswers")) && !scr_dialogue_complete("alchemistBrynnGuinnel00_pc");
}

function scr_npc_drunk_zadok_check_dialogue()
{
    return scr_dialogue_uncomplete("drunkardGuinnelHouse00a") && (instance_exists(o_inv_spirit) || instance_exists(o_inv_mead) || instance_exists(o_inv_ale) || instance_exists(o_inv_wine) || instance_exists(o_inv_wine2) || instance_exists(o_inv_wine1) || instance_exists(o_inv_brandy));
}

function scr_npc_drunk_zadok_complete()
{
    with (o_npc_specialDrunkard01d)
    {
        scr_npc_change_animation(16339);
        audio_stop_sound(work_sound);
        
        with (target_array[time_period])
        {
            ds_list_delete(work_sound_list, 0);
            npc_sprite = 14283;
        }
    }
    
    scr_close_dialog();
}

function scr_npc_drunk_zadok_get_drink_list()
{
    return [5218, 5210, 5209, 5213, 5214, 5217, 5215];
}

function scr_npc_drunk_zadok_check_drink_item()
{
    var _list = scr_npc_drunk_zadok_get_drink_list();
    var _count = array_length(_list);
    
    for (var i = 0; i < _count; i++)
    {
        if (scr_instance_exists_item(_list[i], "count", false, UnknownEnum.Value_1))
            return true;
    }
    
    return false;
}

function scr_npc_drunk_zadok_drink_consume()
{
    var _list = scr_npc_drunk_zadok_get_drink_list();
    var _count = array_length(_list);
    
    for (var i = 0; i < _count; i++)
    {
        var _item = _list[i];
        var _consumed = false;
        
        with (_item)
        {
            if (charge <= 1)
                scr_inventory_change_item(dishes_object);
            else
                charge--;
            
            with (o_dialogue)
            {
                with (owner)
                {
                    with (scr_effect_create(5938, 100, id, id))
                        audio_stop_sound(buff_snd);
                }
            }
            
            _consumed = true;
            break;
        }
        
        if (_consumed)
            break;
    }
}

enum UnknownEnum
{
    Value_1 = 1
}
