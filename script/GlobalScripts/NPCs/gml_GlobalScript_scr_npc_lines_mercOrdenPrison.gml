function scr_npc_lines_mercOrdenPrisonFirstAid()
{
    if (instance_exists(o_skill_first_aid_ico) && o_skill_first_aid_ico.is_open)
        return true;
    
    return false;
}

function scr_npc_lines_mercOrdenPrisonDropKeys()
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        scr_inventory_add_item(9619);
    
    scr_dialogue_complete("mercPrisonDropKeys", 1);
    scr_close_dialog();
}

function scr_npc_lines_mercOrdenPrisonfirstAidHelp()
{
    scr_dialogue_cutscene_skill_cooldown(3531);
    
    with (o_player)
        scr_guiAnimation(10975);
    
    if (instance_exists(o_dialogue))
    {
        with (o_dialogue.owner)
            scr_audio_play_at(292);
    }
    
    scr_dialogue_complete("mercPrisonFirstAid", 1);
    scr_npc_lines_mercOrdenHeal();
}

function scr_npc_lines_mercOrdenPrisonReward()
{
    scr_dialogue_complete("mercPrisonrReward", 1);
    
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
    {
        if (!scr_dialogue_complete("mercPrisonReward00b"))
        {
            scr_inventory_add_item(4776, id, 100);
            scr_inventory_add_item(9619);
            scr_inventory_add_item(2697);
            
            with (instance_nearest(x, y, o_ldoor))
            {
                if (is_execute)
                    break;
                
                is_lock = false;
                event_user(3);
            }
        }
        else
        {
            scr_inventory_add_item(4776, id, 100);
            scr_inventory_add_item(4776, id, 50);
            scr_inventory_add_item(5063);
            scr_inventory_add_item(2697);
            return scr_npc_lines_mercPrison_pre_open();
        }
    }
    
    return false;
}

function scr_npc_lines_mercOrdenCanHeal()
{
    with (o_npc_merc_inn)
    {
        var _door = instance_nearest(x, y, o_ldoor);
        return instance_exists(_door) && _door.is_execute;
    }
}

function scr_npc_lines_mercOrdenHeal()
{
    with (o_npc_merc_inn)
    {
        scr_injury_stabil(id, id, 35, "rlegs");
        scr_npc_change_animation(1967);
    }
}

function scr_npc_lines_mercOrdenTavernReward()
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        scr_inventory_add_item(5215);
    
    scr_close_dialog();
}

function scr_npc_lines_mercPrison_pre_open()
{
    with (o_npc_merc_inn)
    {
        with (o_temp_incr_atr)
        {
            if (target == other.id && atr == "Health_Restoration")
                instance_destroy();
        }
        
        scr_atr_calc(id);
        rumor_id = scr_rumors_choose("Bastion", 999, true);
        return is_string(rumor_id);
    }
    
    return false;
}

function scr_npc_lines_mercPrison_rumor_open()
{
    with (o_npc_merc_inn)
    {
        if (is_string(rumor_id))
            scr_rumors_open(id);
    }
}
