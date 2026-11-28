var _instance = scr_findNearestInstanceDepth(3804, mouse_x, mouse_y);

if (_instance != -4 && scr_isNearestInstanceDepth(_instance, 4018, global.guiMouseX, global.guiMouseY))
{
    with (_instance)
    {
        with (object_index)
        {
            var _netModifier = scr_instance_exists_in_list(5926);
            
            if (_netModifier == -4)
                scr_effect_create(5926, 5, id, id);
        }
        
        if (keyboard_check_pressed(ord("S")))
        {
            var _netSize = netSize;
            
            if (_netSize == "default")
                _netSize = "small";
            else if (_netSize == "small")
                _netSize = "medium";
            else if (_netSize == "medium")
                _netSize = "big";
            else if (_netSize == "big")
                _netSize = "high";
            else if (_netSize == "high")
                _netSize = "default";
            
            with (object_index)
            {
                netSize = _netSize;
                var _netModifier = scr_instance_exists_in_list(5926);
                
                if (_netModifier != -4)
                    instance_destroy(_netModifier);
                
                scr_effect_create(5926, 5, id, id);
            }
        }
        
        var _keyboardX = keyboard_check_pressed(vk_right) - keyboard_check_pressed(vk_left);
        var _keyboardY = keyboard_check_pressed(vk_down) - keyboard_check_pressed(vk_up);
        
        if (_keyboardX != 0 || _keyboardY != 0)
        {
            if (keyboard_check(ord("G")))
            {
                with (object_index)
                {
                    netOffset[0] += _keyboardX;
                    netOffset[1] += _keyboardY;
                }
            }
            
            if (keyboard_check(ord("H")))
            {
                with (object_index)
                {
                    netWaterDeepOffset[0] += _keyboardX;
                    netWaterDeepOffset[1] += _keyboardY;
                }
            }
            
            if (keyboard_check(ord("J")))
            {
                with (object_index)
                {
                    if (__is_undefined(netWaterDeepDrawLimit))
                        netWaterDeepDrawLimit = 0;
                    
                    netWaterDeepDrawLimit += _keyboardY;
                }
            }
            
            with (object_index)
            {
                var _netModifier = scr_instance_exists_in_list(5926);
                
                if (_netModifier != -4)
                {
                    with (_netModifier.net)
                    {
                        offsetX = other.netOffset[0];
                        offsetY = other.netOffset[1];
                        waterDeepOffsetX = other.netWaterDeepOffset[0];
                        waterDeepOffsetY = other.netWaterDeepOffset[1];
                        waterDeepDrawLimit = other.netWaterDeepDrawLimit;
                    }
                }
            }
        }
        
        scr_drawText(x, y - 50, object_get_name(object_index) + "\n" + "netSize: " + string(netSize) + "\n" + "netOffset: [" + string(netOffset[0]) + ", " + string(netOffset[1]) + "]\n" + "netWaterDeepOffset: [" + string(netWaterDeepOffset[0]) + ", " + string(netWaterDeepOffset[1]) + "]\n" + "netWaterDeepDrawLimit: " + string(netWaterDeepDrawLimit), 16777215, 1, 2);
        
        if (keyboard_check_pressed(ord("C")))
        {
            clipboard_set_text("#region Анимация сетки\r\n\r\nnetSize = \"" + netSize + "\";\r\n" + "netOffset = [" + string(netOffset[0]) + ", " + string(netOffset[1]) + "];\r\n" + "netWaterDeepOffset = [" + string(netWaterDeepOffset[0]) + ", " + string(netWaterDeepOffset[1]) + "];\r\n" + "netWaterDeepDrawLimit = " + string(netWaterDeepDrawLimit) + ";\r\n" + "\r\n" + "#endregion");
            other.logTextUpdate(object_get_name(object_index) + " - данные скопированы в буфер обмена!", 255);
        }
    }
}

var _hint = "Наведение на моба + стрелки + \nG - смена смещения в мелководьи / суше\nH - смена смещения в глубокой воде\nJ - смена лимита обрезки сетки в глубокой воде\n\nНаведение на моба + C - копирование данных о сетке моба в буфер обмена";
var _hintHeight = scr_stringGetHeight(_hint);
var _textX = global.cameraX + (global.cameraWidth / 2);
var _textY = (global.cameraY + global.cameraHeight) - _hintHeight - 75;
scr_drawText(_textX, _textY, _hint, 16777215, 1, 0, global.f_dmg);

if (alarm[0] != -1)
    scr_drawText(_textX, _textY - scr_stringGetHeight(logText) - 10, logText, logTextColor, 1);
