var _caravanSizeArray = scr_caravanPositionGetSize();
var _caravanOffsetArray = scr_caravanPositionGetOffset(global.playerGridX, global.playerGridY);
caravanMap = scr_preset_get_map("r_prce_CaravanCamp", global.presets_map_encounter);
caravanWidth = _caravanSizeArray[0];
caravanHeight = _caravanSizeArray[1];
caravanOffsetX = _caravanOffsetArray[0];
caravanOffsetY = _caravanOffsetArray[1];
caravanX = scr_round_cell((room_width - caravanWidth) / 2) + caravanOffsetX;
caravanY = scr_round_cell((room_height - caravanHeight) / 2) + caravanOffsetY;
caravanOffsetDeltaX = 0;
caravanOffsetDeltaY = 0;

if (ds_map_find_value(global.caravanDataMap, "offsetX") != caravanOffsetX)
{
    caravanOffsetDeltaX = caravanOffsetX - ds_map_find_value(global.caravanDataMap, "offsetX");
    ds_map_set(global.caravanDataMap, "offsetX", caravanOffsetX);
}

if (ds_map_find_value(global.caravanDataMap, "offsetY") != caravanOffsetY)
{
    caravanOffsetDeltaY = caravanOffsetY - ds_map_find_value(global.caravanDataMap, "offsetY");
    ds_map_set(global.caravanDataMap, "offsetY", caravanOffsetY);
}

upgradeAreaWidth = 0;
upgradeAreaHeight = 0;
upgradeAreaX = -1;
upgradeAreaY = -1;
biomeKey = scr_globaltile_get("Biome", global.playerGridX, global.playerGridY, "");
biomeKey = "_" + ((biomeKey == "Pine") ? "Middle" : biomeKey);
areaInstancesList = __dsDebuggerListCreate();
biomeInstancesList = __dsDebuggerListCreate();
alarm[0] = 1;
event_user(0);
