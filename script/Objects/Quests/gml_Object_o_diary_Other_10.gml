if (map == -4)
    exit;

var _targetsStructure = -4;
var _targetsStructureSize = 0;
var _loopStep = 1;

if (quest)
{
    title = questText(ds_map_find_value(map, "Name"));
    _targetsStructure = ds_map_find_value(map, "Tasks");
    _targetsStructureSize = ds_list_size(_targetsStructure);
    _loopStep = 5;
    
    for (var _i = 0; _i < _targetsStructureSize; _i += _loopStep)
    {
        var _targetData = scr_journalGetTarget(_i, _targetsStructure, quest, 0, map);
        var _progress = _targetData[1];
        var _progressMax = _targetData[2];
        
        if (_progress == -2 || _progress >= _progressMax)
            continue;
        
        var _target = scr_guiCreateSimple(targetsContainer, 6759, depth);
        
        with (_target)
        {
            map = other.map;
            structure = _targetsStructure;
            quest = other.quest;
            number = _i;
        }
    }
}
else
{
    title = scr_contract_find_text(ds_map_find_value(map, "contract_id"), 1);
    _targetsStructure = ds_map_find_value(map, "Targets");
    _targetsStructureSize = ds_list_size(_targetsStructure);
    var _shift = 0;
    
    for (var _i = 0; _i < _targetsStructureSize; _i += _loopStep)
    {
        var _targetsList = ds_list_find_value(_targetsStructure, _i);
        var _targetsListSize = ds_list_size(_targetsList);
        
        for (var j = 0; j < _targetsListSize; j += 6)
        {
            var _targetData = scr_journalGetTarget(j, _targetsList, 0, _shift, map);
            var _progress = _targetData[1];
            var _progressMax = _targetData[2];
            _shift++;
            
            if (_progress == -2 || _progress >= _progressMax)
                continue;
            
            var _target = scr_guiCreateSimple(targetsContainer, 6759, depth);
            
            with (_target)
            {
                map = other.map;
                structure = _targetsList;
                quest = other.quest;
                shift = _shift - 1;
                number = j;
            }
        }
    }
}

with (targetsContainer)
{
    for (var _i = 0; _i < guiChildrenCount; _i++)
    {
        with (ds_list_find_value(guiChildrenList, _i))
        {
            guiVisibility = false;
            scr_guiVisibleUpdate(id, false);
        }
    }
}

stateEvent = 1;
