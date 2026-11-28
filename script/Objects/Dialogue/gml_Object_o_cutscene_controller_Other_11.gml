debug_print("Cutscene stop");
cutscene_on = false;

with (o_floor_target)
    can_move = true;

with (o_player)
    dont_stop_me_now = false;

with (o_dialogue)
{
    if (is_activate)
        continue;
    
    with (render)
        event_user(0);
    
    scr_dialogue_context_set(dialog_id);
    print("Cutscene continue dialogue:", topic, text_fragment);
    
    if (scr_dialogue_fragment_is(topic, "end"))
    {
        print("Dialogue destroyed by Cutscene controller");
        instance_destroy();
    }
    else
    {
        is_activate = true;
    }
}

var _caravan_x = scr_caravanPositionGetX();
var _caravan_y = scr_caravanPositionGetY();

if (_caravan_x != -1 && _caravan_y != -1)
{
    var _px = global.playerGridX;
    var _py = global.playerGridY;
    
    if (_px == _caravan_x && _py == _caravan_y && canDoCaravanUpgradesVerrenWalkCutscene)
    {
        print("Checking for caravan upgrade cutscene events");
        var _cutscene_dialog_id = undefined;
        
        if (instance_exists(o_verren_brynn))
        {
            var _upgrade_count = scr_caravanUpgradeCountOpen(true);
            print("Unlocked upgrades:", _upgrade_count);
            
            if (_upgrade_count >= 4 && !scr_dialogue_complete("verrenCommA00"))
                _cutscene_dialog_id = "verren_comm1";
            else if (_upgrade_count >= 10 && !scr_dialogue_complete("verrenCommB00") && scr_caravanUpgradeIsOpen("Pigeon") && scr_caravanUpgradeIsOpen("Network"))
                _cutscene_dialog_id = "verren_comm2";
            
            if (scr_quest_get_active("CaravanUpgrades") && scr_caravanUpgradeIsOpen("Flagpole") && scr_quest_get_progress("CaravanUpgrades", "CaravanUpgrades_Upgrade") <= 0 && !scr_dialogue_complete("upgradeVerren06"))
            {
                _cutscene_dialog_id = "verren_upgrade_final";
                scr_dialogue_complete("upgradeVerren06", 1);
            }
        }
        
        print("Caravan upgrade dialogue:", _cutscene_dialog_id);
        
        if (is_string(_cutscene_dialog_id) && scr_dialogue_is_first_talk(_cutscene_dialog_id))
        {
            canDoCaravanUpgradesVerrenWalkCutscene = false;
            
            with (instance_create_depth(0, 0, 0, o_CaravanUpgrades_VerrenWalk_controller))
                dialog_id = _cutscene_dialog_id;
        }
    }
}
