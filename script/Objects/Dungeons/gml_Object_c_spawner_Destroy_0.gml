var _entitiesIDsArrayLength = array_length(entitiesIDsArray);

for (var _i = 0; _i < _entitiesIDsArrayLength; _i++)
{
    var _entityID = entitiesIDsArray[_i];
    
    if (_entityID != -4)
    {
        scr_locationRoomEntityGenerateType(_entityID, type);
        scr_locationRoomEntityGenerateTag(_entityID, tag);
        scr_locationRoomEntityGeneratePresetTag(_entityID, presetTag);
    }
}
