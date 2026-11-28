function scr_control_init()
{
    ini_open("settings.ini");
    scr_controlActionKeyLoad(0, 104, 38, false, false);
    scr_controlActionKeyLoad(1, 98, 40, false, false);
    scr_controlActionKeyLoad(2, 100, 37, false, false);
    scr_controlActionKeyLoad(3, 102, 39, false, false);
    scr_controlActionKeyLoad(4, 103, 999999, false, false);
    scr_controlActionKeyLoad(5, 105, 999999, false, false);
    scr_controlActionKeyLoad(6, 97, 999999, false, false);
    scr_controlActionKeyLoad(7, 99, 999999, false, false);
    scr_controlActionKeyLoad(8, 32, 101, false, false);
    scr_controlActionKeyLoad(9, 32, 999999, false, false);
    scr_controlActionKeyLoad(10, 96, 71, false, false);
    scr_controlActionKeyLoad(11, 87, 999999, false, false);
    scr_controlActionKeyLoad(12, 17, 999999, false, false);
    scr_controlActionKeyLoad(13, 73, 999999, false, false);
    scr_controlActionKeyLoad(14, 18, 999999, false, false);
    scr_controlActionKeyLoad(15, 67, 999999, false, false);
    scr_controlActionKeyLoad(16, 83, 999999, false, false);
    scr_controlActionKeyLoad(19, 113, 999999, false, false);
    scr_controlActionKeyLoad(18, 82, 999999, false, false);
    scr_controlActionKeyLoad(17, 66, 999999, false, false);
    scr_controlActionKeyLoad(20, 74, 999999, false, false);
    scr_controlActionKeyLoad(21, 77, 999999, false, false);
    scr_controlActionKeyLoad(22, 65, 999999, false, false);
    scr_controlActionKeyLoad(23, 33, 999999, false, false);
    scr_controlActionKeyLoad(24, 34, 999999, false, false);
    scr_controlActionKeyLoad(25, 3, 999999, true, false);
    scr_controlActionKeyLoad(26, 1, 999999, true, false, true);
    scr_controlActionKeyLoad(27, 2, 999999, true, false, true);
    scr_controlActionKeyLoad(28, 27, 999999, false, false, true);
    scr_controlActionKeyLoad(29, 84, 999999, false, false, true);
    scr_controlActionKeyLoad(30, 76, 999999, false, false, true);
    ini_close();
    global.control_buttons[19] = [999999, 999999, false, false, false];
    var _keysArrayLength = array_length(global.control_buttons);
    
    for (var _i = 0; _i < _keysArrayLength; _i++)
    {
        var _keysDataArray = global.control_buttons[_i];
        var _key1 = _keysDataArray[0];
        var _key2 = _keysDataArray[1];
        var _keyIsMouse1 = _keysDataArray[2];
        var _keyIsMouse2 = _keysDataArray[3];
        var _keyIsTechnical = _keysDataArray[4];
        
        if (_i == 9 || _keyIsTechnical)
            continue;
        
        if (_key1 != 999999 || _key2 != 999999)
        {
            for (var _j = 0; _j < _keysArrayLength; _j++)
            {
                var _otherKeysDataArray = global.control_buttons[_j];
                var _otherKey1 = _otherKeysDataArray[0];
                var _otherKey2 = _otherKeysDataArray[1];
                var _otherKeyIsMouse1 = _otherKeysDataArray[2];
                var _otherKeyIsMouse2 = _otherKeysDataArray[3];
                var _otherKeyIsTechnical = _otherKeysDataArray[4];
                
                if (_j == 9 || _j == _i || _otherKeyIsTechnical)
                    continue;
                
                if ((_otherKey1 == _key1 && _otherKeyIsMouse1 == _keyIsMouse1) || (_otherKey1 == _key2 && _otherKeyIsMouse1 == _keyIsMouse2))
                {
                    _otherKeysDataArray[0] = 999999;
                    _otherKeysDataArray[2] = false;
                }
                
                if ((_otherKey2 == _key1 && _otherKeyIsMouse2 == _keyIsMouse1) || (_otherKey2 == _key2 && _otherKeyIsMouse2 == _keyIsMouse2))
                {
                    _otherKeysDataArray[1] = 999999;
                    _otherKeysDataArray[3] = false;
                }
                
                global.control_buttons[_j] = _otherKeysDataArray;
            }
        }
    }
}
