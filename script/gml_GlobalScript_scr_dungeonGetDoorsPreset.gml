function scr_dungeonGetDoorsPreset(arg0, arg1, arg2)
{
    var _settings = o_dungeon_controller.settings;
    var _doorObjHor = "o_cryptdoor_horizontal";
    var _doorObjVer = "o_cryptdoor_vertical";
    var _doorObjHorBig = "o_doubledoor_proselyte_hor";
    var _doorObjVerBig = "o_doubledoor_proselyte";
    
    switch (_settings.DungeonType)
    {
        case "Crypt":
            _doorObjHor = "o_cryptdoor_horizontal";
            _doorObjVer = "o_cryptdoor_vertical";
            break;
        
        case "Catacombs":
            var _firstFloorHor = ["o_door_proselyte_open", "o_door_proselyte_closed"];
            var _secondFloorHor = ["o_door_proselyte_jail_open", "o_door_proselyte_jail_closed"];
            _doorObjHor = (_settings.CurrentFloor == 1) ? _firstFloorHor[irandom(1)] : _secondFloorHor[irandom(1)];
            var _firstFloorVer = ["o_door_proselyte_open_hor", "o_door_proselyte_closed_hor"];
            var _secondFloorVer = ["o_door_proselyte_jail_open_hor", "o_door_proselyte_jail_closed_hor"];
            _doorObjVer = (_settings.CurrentFloor == 1) ? _firstFloorVer[irandom(1)] : _secondFloorVer[irandom(1)];
            _doorObjHorBig = "o_doubledoor_proselyte_hor";
            _doorObjVerBig = "o_doubledoor_proselyte";
            break;
        
        case "Church":
            _doorObjHor = "o_door_proselyte_spawner_hor";
            _doorObjVer = "o_door_proselyte_spawner_ver";
            var _firstFloorHor = ["o_door_proselyte_open", "o_door_proselyte_closed"];
            var _secondFloorHor = ["o_door_proselyte_jail_open", "o_door_proselyte_jail_closed"];
            _doorObjHor = (_settings.CurrentFloor != 1) ? _firstFloorHor[irandom(1)] : _secondFloorHor[irandom(1)];
            var _firstFloorVer = ["o_door_proselyte_open_hor", "o_door_proselyte_closed_hor"];
            var _secondFloorVer = ["o_door_proselyte_jail_open_hor", "o_door_proselyte_jail_closed_hor"];
            _doorObjVer = (_settings.CurrentFloor != 1) ? _firstFloorVer[irandom(1)] : _secondFloorVer[irandom(1)];
            _doorObjHorBig = "o_doubledoor_proselyte_hor";
            _doorObjVerBig = "o_doubledoor_proselyte";
            break;
        
        case "Bastion":
            _doorObjHor = "o_door";
            _doorObjVer = "o_door_hor";
            _doorObjHorBig = "o_doubledoor_bastion_hor";
            _doorObjVerBig = "o_doubledoor_bastion";
            break;
        
        case "Cave":
            break;
    }
    
    if (arg1.Type == "catacombs_Ascension" || arg2.Type == "catacombs_Ascension")
    {
        if (_settings.CurrentFloor > 1)
        {
            _doorObjHorBig = "o_doubledoor_bastion_hor";
            _doorObjVerBig = "o_doubledoor_bastion";
        }
    }
    
    if (arg1.Type == "bastion_StolenGoods" || arg2.Type == "bastion_StolenGoods")
        _doorObjHor = "o_door_ContractBastion_3lock";
    
    if (arg1.Type == "Armory" || arg2.Type == "Armory")
    {
        _doorObjHorBig = "o_doubledoor_bastion_armory_hor";
        _doorObjVerBig = "o_doubledoor_bastion_armory";
    }
    
    switch (arg0)
    {
        case "doorHor":
            return _doorObjHor;
            break;
        
        case "doorVer":
            return _doorObjVer;
            break;
        
        case "doorHorDouble":
            return _doorObjHorBig;
            break;
        
        case "doorVerDouble":
            return _doorObjVerBig;
            break;
    }
}
