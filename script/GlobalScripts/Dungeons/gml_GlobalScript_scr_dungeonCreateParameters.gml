function scr_dungeonCreateParameters(arg0, arg1)
{
    var _parameters = new ctr_dungeonRoomsNumberInit();
    _parameters.loopRoom = arg0.HasLoop ? 1 : 0;
    _parameters.libraryRoom = arg0.HasLibrary ? 1 : 0;
    _parameters.alchemyRoom = arg0.HasAlchemy ? 1 : 0;
    _parameters.kitchenRoom = arg0.HasKitchen ? 1 : 0;
    _parameters.kennelRoom = arg0.HasKennel ? 1 : 0;
    _parameters.armoryRoom = arg0.HasArmory ? 1 : 0;
    
    if (arg1)
    {
        var _sizeCustomRooms = array_length(global.customDungeonSetting);
        var _roomsArray = array_create(0);
        
        for (var i = 0; i < _sizeCustomRooms; i += 2)
        {
            var _roomNameId = global.customDungeonSetting[i];
            array_push(_roomsArray, __asset_get_index(_roomNameId));
        }
        
        _parameters.roomsArray = [new ctr_roomsArray("None", _roomsArray)];
        return _parameters;
    }
    else
    {
        if (arg0.CurrentFloor == 1)
            scr_dungeonSpecialRoomInit(arg0);
        
        scr_dungeonGetParameters(arg0, _parameters);
        
        if (arg0.HasSecretRoom)
        {
            arg0.HasSecretRoom = scr_dungeonHasRoomInPool(_parameters.roomsArray, "Secret");
            
            if (arg0.HasSecretRoom)
            {
                _parameters.secretRoom = 1;
            }
            else
            {
            }
        }
        
        return _parameters;
    }
}
