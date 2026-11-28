function scr_locationFlagsOutput(arg0)
{
    var _locationDataMap = scr_locationGet(arg0);
    
    if (_locationDataMap == -1)
    {
        __show_debug_message("[LOCATION ROOM] Location " + string(arg0) + " doesn't exist, flags are empty!");
        exit;
    }
    
    var _roomsTagsArray = ds_map_keys_to_array(_locationDataMap);
    var _roomsTagsArrayLength = array_length(_roomsTagsArray);
    
    if (_roomsTagsArrayLength == 0)
    {
        __show_debug_message("[LOCATION ROOM] Location " + string(arg0) + " doesn't have any rooms, flags are empty!");
        exit;
    }
    
    for (var _i = 0; _i < _roomsTagsArrayLength; _i++)
    {
        var _roomTag = _roomsTagsArray[_i];
        var _roomDataMap = scr_locationRoomGet(arg0, _roomTag);
        var _presetsTagsArray = ds_map_keys_to_array(_roomDataMap);
        var _presetsTagsArrayLength = array_length(_presetsTagsArray);
        
        for (var _j = 0; _j < _presetsTagsArrayLength; _j++)
        {
            var _presetTag = _presetsTagsArray[_j];
            var _text = "";
            _text += ("[LOCATION FLAGS] Location " + arg0 + " - Room " + string(_roomTag) + " - Preset: " + _presetTag + "\n");
            _text += ("Mobs: " + string(scr_locationRoomPresetFlagGet(arg0, _roomTag, _presetTag, 1)) + "\n");
            _text += ("Npc: " + string(scr_locationRoomPresetFlagGet(arg0, _roomTag, _presetTag, 2)) + "\n");
            _text += ("Corpses: " + string(scr_locationRoomPresetFlagGet(arg0, _roomTag, _presetTag, 4)) + "\n");
            _text += ("LootRoom: " + string(scr_locationRoomPresetFlagGet(arg0, _roomTag, _presetTag, 8)) + "\n");
            _text += ("LootDrop: " + string(scr_locationRoomPresetFlagGet(arg0, _roomTag, _presetTag, 16)) + "\n");
            _text += ("LootGrow: " + string(scr_locationRoomPresetFlagGet(arg0, _roomTag, _presetTag, 32)) + "\n");
            _text += ("StuffRoom: " + string(scr_locationRoomPresetFlagGet(arg0, _roomTag, _presetTag, 64)) + "\n");
            _text += ("StuffGrow: " + string(scr_locationRoomPresetFlagGet(arg0, _roomTag, _presetTag, 128)) + "\n");
            _text += ("ContainersRoom: " + string(scr_locationRoomPresetFlagGet(arg0, _roomTag, _presetTag, 256)) + "\n");
            _text += ("ContainersGrow: " + string(scr_locationRoomPresetFlagGet(arg0, _roomTag, _presetTag, 512)) + "\n");
            _text += ("ContainersCrime: " + string(scr_locationRoomPresetFlagGet(arg0, _roomTag, _presetTag, 512)) + "\n");
            _text += ("Doors: " + string(scr_locationRoomPresetFlagGet(arg0, _roomTag, _presetTag, 2048)) + "\n");
            _text += ("Transitions: " + string(scr_locationRoomPresetFlagGet(arg0, _roomTag, _presetTag, 4096)) + "\n");
            _text += ("Marks: " + string(scr_locationRoomPresetFlagGet(arg0, _roomTag, _presetTag, 8192)) + "\n");
            _text += ("Triggers: " + string(scr_locationRoomPresetFlagGet(arg0, _roomTag, _presetTag, 16384)) + "\n");
            _text += ("TriggersAmbush: " + string(scr_locationRoomPresetFlagGet(arg0, _roomTag, _presetTag, 32768)) + "\n");
            _text += ("Insects: " + string(scr_locationRoomPresetFlagGet(arg0, _roomTag, _presetTag, 65536)) + "\n");
            __show_debug_message(_text);
        }
    }
}
