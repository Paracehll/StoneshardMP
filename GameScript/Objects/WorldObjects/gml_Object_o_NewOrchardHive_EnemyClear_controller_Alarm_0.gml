alarm[0] = 5;
var _active = false;

if (scr_quest_get_active("NewOrchardHive"))
    _active = true;

var _hornets_cleared = !instance_exists(o_hornets);
var _hives_cleared = !instance_exists(o_hornethive);

if (scr_mannshire_questNewOrchardHive_check_hive_hornets())
    _hornets_cleared = false;

if (_active)
{
    if (_hornets_cleared && scr_quest_get_progress("NewOrchardHive", "NewOrchardHive_KillHornets") <= 0)
    {
        scr_quest_set_progress("NewOrchardHive", "NewOrchardHive_KillHornets", 1);
        
        if (scr_quest_get_progress("NewOrchardHive", "NewOrchardHive_DestroyHive") <= 0)
            scr_quest_set_progress("NewOrchardHive", "NewOrchardHive_DestroyHive", 0);
    }
    
    if (_hives_cleared && scr_quest_get_progress("NewOrchardHive", "NewOrchardHive_DestroyHive") <= 0)
    {
        scr_quest_set_progress("NewOrchardHive", "NewOrchardHive_DestroyHive", 1);
        
        if (scr_quest_get_progress("NewOrchardHive", "NewOrchardHive_KillHornets") <= 0)
            scr_quest_set_progress("NewOrchardHive", "NewOrchardHive_KillHornets", 0);
    }
}

if (_hornets_cleared && _hives_cleared)
{
    if (_active)
        scr_quest_set_progress("NewOrchardHive", "NewOrchardHive_Return", 0);
    
    scr_dialogue_complete("__newochardhive_hives_cleared", true);
    instance_destroy();
    exit;
}
