function scr_mannshire_questNewOrchardHive_init_npc()
{
    postTakeDamage = function(arg0)
    {
        if (scr_quest_get_complete("NewOrchardHive"))
            exit;
        
        if (instance_is(arg0, 5145))
            scr_dialogue_complete("__newochardhive_npcs_attacked_flag", true);
    };
}

function scr_mannshire_questNewOrchardHive_reward_1()
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
        scr_inventory_add_item(4776, id, 50);
}

function scr_mannshire_questNewOrchardHive_reward_2()
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 4762))
    {
        scr_inventory_add_item(2234);
        scr_inventory_add_item(2296);
        scr_inventory_add_item(4776, id, 150);
    }
}

function scr_mannshire_questNewOrchardHive_check_hives()
{
    if (room != r_NewOrchard && !scr_dialogue_complete("__newochardhive_hives_cleared"))
        return true;
    
    return instance_exists(o_hornethive);
}

function scr_mannshire_questNewOrchardHive_check_hive_hornets()
{
    var _current_hive = instance_is(self, 1842) ? id : -4;
    
    with (o_enemy_pass_disturbed_hive)
    {
        if (instance_is(owner, 1842) && id != _current_hive)
        {
            if (save_counter < 9)
                return true;
        }
    }
    
    return false;
}
