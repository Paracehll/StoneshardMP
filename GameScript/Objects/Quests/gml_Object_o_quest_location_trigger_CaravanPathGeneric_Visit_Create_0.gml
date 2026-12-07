var _QuestId = -1;
var _taskName = -1;
var _isComplete = false;

switch (room)
{
    case r_RottenWillowInn:
        _QuestId = "CaravanPathRottenWillow";
        _taskName = "CaravanPathRottenWillow_Visit";
        _isComplete = true;
        break;
    
    case r_Denbrie:
        _QuestId = "CaravanPathDenbrie";
        _taskName = "CaravanPathDenbrie_Visit";
        _isComplete = true;
        break;
}

if (is_string(_QuestId))
{
    if (scr_quest_get_progress(_QuestId, _taskName) == 0)
    {
        scr_quest_set_progress(_QuestId, _taskName, 1);
        
        if (_isComplete)
            scr_quest_set_complete(_QuestId);
    }
}

instance_destroy();
