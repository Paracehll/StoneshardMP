is_activate = false;

if (scr_dialogue_complete("priestMannshireHerbalistBook") && !scr_dialogue_complete("priestMannshireHerbalistOutcome"))
{
    var _timestamp = undefined;
    var _daysPassed = undefined;
    
    with (o_npc_priest_mannshire)
    {
        _timestamp = scr_npc_get_global_info("reward_timestamp");
        _daysPassed = scr_timeGetPassed(_timestamp, 3);
        other.owner = id;
    }
    
    if (_daysPassed >= 2)
    {
        dialog_id = "mannshire_priest_herbalist_outcome";
        is_activate = true;
    }
}
