global.biomeTimer = 0;
global.biomeRemoveTimer = 0;
scr_caravanLoaderBiomeCollect();
scr_caravanLoaderBiomeRemove("CampRemains");
room_pack_include_layer("CampRemains" + biomeKey);
room_pack_load_map(caravanMap, caravanX, caravanY);

if (hasForest)
{
    room_pack_include_layer("CampRemains_Forest");
    room_pack_load_map(caravanMap, caravanX, caravanY);
}

var _locationTag = scr_locationGenerateTag();
var _roomTag = scr_locationRoomGenerateTag();
var _presetTag = "caravanRemains";

if (scr_locationRoomPresetFlagGet(_locationTag, _roomTag, "caravanRemains", 8, true))
{
    scr_locationRoomEntityInitDataSet("dynamic", "room", "caravanRemains");
    room_pack_include_layer("CampRemains_LootMarkers");
    room_pack_load_map(caravanMap, caravanX, caravanY);
    scr_locationRoomEntityInitDataReset();
    scr_locationRoomPresetSpawnersExecute(3970, "dynamic", "room", "caravanRemains");
}

scr_locationRoomPresetLoaderCreate(_locationTag, _roomTag, _presetTag);
scr_locationRoomPresetSaverCreate(_locationTag, _roomTag, _presetTag);
