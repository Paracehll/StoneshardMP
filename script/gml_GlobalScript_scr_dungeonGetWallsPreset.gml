function scr_dungeonGetWallsPreset(arg0, arg1 = o_dungeon_controller.settings)
{
    var _wallObj = "o_wall_crypt";
    var _wallBottomObj = "o_wall_crypt_bottom";
    var _wallBigHorizontalConnectDown = "o_crypt_3x3_vertical01";
    var _wallBigHorizontalConnectUp = "o_crypt_3x3_vertical02";
    var _wallBigVerticalConnectDown = "o_crypt_3x3_horisontal02";
    var _wallBigVerticalConnectUp = "o_crypt_3x3_horisontal01";
    var _sprite = "s_cryptwall_up";
    
    switch (arg1.DungeonType)
    {
        case "Crypt":
            _wallObj = "o_wall_crypt";
            _wallBottomObj = "o_wall_crypt_bottom";
            _wallBigHorizontalConnectDown = "o_crypt_3x3_vertical01";
            _wallBigHorizontalConnectUp = "o_crypt_3x3_vertical02";
            _wallBigVerticalConnectDown = "o_crypt_3x3_horisontal02";
            _wallBigVerticalConnectUp = "o_crypt_3x3_horisontal01";
            _sprite = "s_cryptwall_up";
            break;
        
        case "Catacombs":
            _wallObj = (arg1.CurrentFloor == 1) ? "o_wall_church" : "o_wall_proselyte";
            _wallBottomObj = (arg1.CurrentFloor == 1) ? "o_wall_church_bottom" : "o_wall_proselyte_bottom";
            _sprite = "s_proselytedungeon_upwall";
            break;
        
        case "Church":
            _wallObj = (arg1.CurrentFloor == 1) ? "o_wall_proselyte" : "o_wall_church";
            _wallBottomObj = (arg1.CurrentFloor == 1) ? "o_wall_proselyte_bottom" : "o_wall_church_bottom";
            _wallBigHorizontalConnectDown = "o_crypt_3x3_vertical01";
            _wallBigHorizontalConnectUp = "o_crypt_3x3_vertical02";
            _wallBigVerticalConnectDown = "o_crypt_3x3_horisontal02";
            _wallBigVerticalConnectUp = "o_crypt_3x3_horisontal01";
            _sprite = "s_proselytedungeon_upwall";
            break;
        
        case "Bastion":
            _wallObj = "o_wall_fortress";
            _sprite = "s_dungeon_upwall";
            _wallBottomObj = "o_wall_fortress_bottom";
            break;
        
        case "Cave":
            _wallObj = "o_caveWall20";
            _sprite = "s_cavernwall20";
            break;
    }
    
    switch (arg0)
    {
        case "sprite":
            return _sprite;
            break;
        
        case "wall":
            return _wallObj;
            break;
        
        case "wallBottom":
            return _wallBottomObj;
            break;
        
        case "connectBigHorDown":
            return _wallBigHorizontalConnectDown;
            break;
        
        case "connectBigHorUp":
            return _wallBigHorizontalConnectUp;
            break;
        
        case "connectBigVerDown":
            return _wallBigVerticalConnectDown;
            break;
        
        case "connectBigVerUp":
            return _wallBigVerticalConnectUp;
            break;
    }
}
