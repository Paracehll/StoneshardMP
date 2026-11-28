var _tileType = scr_globaltile_get("Type");
var _tileSubtype = scr_globaltile_get("Subtype");
var _class = scr_globaltile_get("Class");
scr_perkTriggerCall(UnknownEnum.Value_12, global.playerGridX, global.playerGridY, _tileType, _tileSubtype, _class);

enum UnknownEnum
{
    Value_12 = 12
}
