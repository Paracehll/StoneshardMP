var _taskCoordsArray = scr_journalTaskGetCoords(map, quest);

with (o_globalmap)
{
    mapTargetGridX = _taskCoordsArray[0];
    mapTargetGridY = _taskCoordsArray[1];
}
