event_inherited();
isSaveZone(false);
var road = scr_globaltile_get("Road", gridX, gridY);
hasExit = false;

if (road[UnknownEnum.Value_3] != -4)
    hasExit = road[UnknownEnum.Value_3][UnknownEnum.Value_0] || road[UnknownEnum.Value_3][UnknownEnum.Value_2] || road[UnknownEnum.Value_3][UnknownEnum.Value_1] || road[UnknownEnum.Value_3][UnknownEnum.Value_3];

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2,
    Value_3
}
