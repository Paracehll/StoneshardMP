function scr_guiControllerInteractiveUpdate()
{
    with (global.guiController)
    {
        var _mouseStateLeft = -4;
        var _mouseStateLeftGlobal = -4;
        var _mouseStateRight = -4;
        var _mouseStateRightGlobal = -4;
        var _mouseStateSide1 = -4;
        var _mouseStateSide1Global = -4;
        var _mouseStateSide2 = -4;
        var _mouseStateSide2Global = -4;
        var _mouseStateMiddle = -4;
        var _mouseStateMiddleGlobal = -4;
        var _mouseStateWheel = -4;
        var _mouseStateWheelGlobal = -4;
        var _mouseStateMove = -4;
        var _mouseStateMoveGlobal = -4;
        global.guiMousePreviousX = global.guiMouseX;
        global.guiMousePreviousY = global.guiMouseY;
        global.guiMouseX = (-5000 - global.gameframe_offset_left - (global.window_offset_x / (global.window_ratio * global.cameraScale))) + (window_mouse_get_x() / (global.window_ratio * global.cameraScale));
        global.guiMouseY = (-5000 - global.gameframe_offset_top - (global.window_offset_y / (global.window_ratio * global.cameraScale))) + (window_mouse_get_y() / (global.window_ratio * global.cameraScale));
        global.guiMouseDeltaX = global.guiMouseX - global.guiMousePreviousX;
        global.guiMouseDeltaY = global.guiMouseY - global.guiMousePreviousY;
        
        if (global.guiMouseDeltaX != 0 || global.guiMouseDeltaY != 0)
        {
            _mouseStateMove = 19;
            _mouseStateMoveGlobal = 37;
        }
        
        if (mouse_check_button_pressed(mb_left))
        {
            _mouseStateLeft = 2;
            _mouseStateLeftGlobal = 20;
        }
        else if (mouse_check_button_released(mb_left))
        {
            _mouseStateLeft = 4;
            _mouseStateLeftGlobal = 22;
        }
        else if (mouse_check_button(mb_left))
        {
            _mouseStateLeft = 3;
            _mouseStateLeftGlobal = 21;
        }
        
        if (mouse_check_button_pressed(mb_right))
        {
            _mouseStateRight = 5;
            _mouseStateRightGlobal = 23;
        }
        else if (mouse_check_button_released(mb_right))
        {
            _mouseStateRight = 7;
            _mouseStateRightGlobal = 25;
        }
        else if (mouse_check_button(mb_right))
        {
            _mouseStateRight = 6;
            _mouseStateRightGlobal = 24;
        }
        
        if (mouse_check_button_pressed(mb_side1))
        {
            _mouseStateSide1 = 8;
            _mouseStateSide1Global = 26;
        }
        else if (mouse_check_button_released(mb_side1))
        {
            _mouseStateSide1 = 10;
            _mouseStateSide1Global = 28;
        }
        else if (mouse_check_button(mb_side1))
        {
            _mouseStateSide1 = 9;
            _mouseStateSide1Global = 27;
        }
        
        if (mouse_check_button_pressed(mb_side2))
        {
            _mouseStateSide2 = 11;
            _mouseStateSide2Global = 29;
        }
        else if (mouse_check_button_released(mb_side2))
        {
            _mouseStateSide2 = 13;
            _mouseStateSide2Global = 31;
        }
        else if (mouse_check_button(mb_side2))
        {
            _mouseStateSide2 = 12;
            _mouseStateSide2Global = 30;
        }
        
        if (mouse_check_button_pressed(mb_middle))
        {
            _mouseStateMiddle = 14;
            _mouseStateMiddleGlobal = 32;
        }
        else if (mouse_check_button_released(mb_middle))
        {
            _mouseStateMiddle = 16;
            _mouseStateMiddleGlobal = 34;
        }
        else if (mouse_check_button(mb_middle))
        {
            _mouseStateMiddle = 15;
            _mouseStateMiddleGlobal = 33;
        }
        
        if (mouse_wheel_up())
        {
            _mouseStateWheel = 17;
            _mouseStateWheelGlobal = 35;
        }
        else if (mouse_wheel_down())
        {
            _mouseStateWheel = 18;
            _mouseStateWheelGlobal = 36;
        }
        
        var _focusID = -4;
        var _interactiveObjectFocus = interactiveObjectFocus;
        
        if (object_exists(_interactiveObjectFocus))
        {
            var _focusListSize = instance_position_list(global.guiMouseX, global.guiMouseY, _interactiveObjectFocus, interactiveFocusList, false);
            
            for (var _i = 0; _i < _focusListSize; _i++)
            {
                with (ds_list_find_value(interactiveFocusList, _i))
                {
                    if (visible && guiInteractiveEvent != -4 && scr_guiVisibleAreaIsInBoundsPoint(id, global.guiMouseX, global.guiMouseY) && can_press_gui())
                        _focusID = id;
                }
                
                if (_focusID != -4)
                    break;
            }
            
            __dsDebuggerListClear(interactiveFocusList);
        }
        
        if (_focusID != interactiveFocusID)
        {
            if (scr_guiInteractiveStateExists(interactiveFocusID, 1))
                scr_guiInteractiveEventPerform(interactiveFocusID, 1);
            
            interactiveFocusID = _focusID;
            
            if (scr_guiInteractiveStateExists(interactiveFocusID, 0))
                scr_guiInteractiveEventPerform(interactiveFocusID, 0);
        }
        
        if (interactiveFocusID != -4)
        {
            if (scr_guiInteractiveStateExists(interactiveFocusID, _mouseStateLeft))
                scr_guiInteractiveEventPerform(interactiveFocusID, _mouseStateLeft);
            
            if (scr_guiInteractiveStateExists(interactiveFocusID, _mouseStateRight))
                scr_guiInteractiveEventPerform(interactiveFocusID, _mouseStateRight);
            
            if (scr_guiInteractiveStateExists(interactiveFocusID, _mouseStateSide1))
                scr_guiInteractiveEventPerform(interactiveFocusID, _mouseStateSide1);
            
            if (scr_guiInteractiveStateExists(interactiveFocusID, _mouseStateSide2))
                scr_guiInteractiveEventPerform(interactiveFocusID, _mouseStateSide2);
            
            if (scr_guiInteractiveStateExists(interactiveFocusID, _mouseStateMiddle))
                scr_guiInteractiveEventPerform(interactiveFocusID, _mouseStateMiddle);
            
            if (scr_guiInteractiveStateExists(interactiveFocusID, _mouseStateWheel))
                scr_guiInteractiveEventPerform(interactiveFocusID, _mouseStateWheel);
            
            if (scr_guiInteractiveStateExists(interactiveFocusID, _mouseStateMove))
                scr_guiInteractiveEventPerform(interactiveFocusID, _mouseStateMove);
        }
        
        var _interactiveObjectGlobal = interactiveObjectGlobal;
        
        if (object_exists(_interactiveObjectGlobal))
        {
            if (_mouseStateLeftGlobal != -4)
            {
                var _stateList = ds_list_find_value(interactiveList, _mouseStateLeftGlobal);
                var _stateListSize = ds_list_size(_stateList);
                
                for (var _i = 0; _i < _stateListSize; _i++)
                {
                    with (ds_list_find_value(_stateList, _i))
                    {
                        if (object_is(object_index, _interactiveObjectGlobal))
                            scr_guiInteractiveEventPerform(id, _mouseStateLeftGlobal);
                    }
                }
            }
            
            if (_mouseStateRightGlobal != -4)
            {
                var _stateList = ds_list_find_value(interactiveList, _mouseStateRightGlobal);
                var _stateListSize = ds_list_size(_stateList);
                
                for (var _i = 0; _i < _stateListSize; _i++)
                {
                    with (ds_list_find_value(_stateList, _i))
                    {
                        if (object_is(object_index, _interactiveObjectGlobal))
                            scr_guiInteractiveEventPerform(id, _mouseStateRightGlobal);
                    }
                }
            }
            
            if (_mouseStateSide1Global != -4)
            {
                var _stateList = ds_list_find_value(interactiveList, _mouseStateSide1Global);
                var _stateListSize = ds_list_size(_stateList);
                
                for (var _i = 0; _i < _stateListSize; _i++)
                {
                    with (ds_list_find_value(_stateList, _i))
                    {
                        if (object_is(object_index, _interactiveObjectGlobal))
                            scr_guiInteractiveEventPerform(id, _mouseStateSide1Global);
                    }
                }
            }
            
            if (_mouseStateSide2Global != -4)
            {
                var _stateList = ds_list_find_value(interactiveList, _mouseStateSide2Global);
                var _stateListSize = ds_list_size(_stateList);
                
                for (var _i = 0; _i < _stateListSize; _i++)
                {
                    with (ds_list_find_value(_stateList, _i))
                    {
                        if (object_is(object_index, _interactiveObjectGlobal))
                            scr_guiInteractiveEventPerform(id, _mouseStateSide2Global);
                    }
                }
            }
            
            if (_mouseStateMiddleGlobal != -4)
            {
                var _stateList = ds_list_find_value(interactiveList, _mouseStateMiddleGlobal);
                var _stateListSize = ds_list_size(_stateList);
                
                for (var _i = 0; _i < _stateListSize; _i++)
                {
                    with (ds_list_find_value(_stateList, _i))
                    {
                        if (object_is(object_index, _interactiveObjectGlobal))
                            scr_guiInteractiveEventPerform(id, _mouseStateMiddleGlobal);
                    }
                }
            }
            
            if (_mouseStateWheelGlobal != -4)
            {
                var _stateList = ds_list_find_value(interactiveList, _mouseStateWheelGlobal);
                var _stateListSize = ds_list_size(_stateList);
                
                for (var _i = 0; _i < _stateListSize; _i++)
                {
                    with (ds_list_find_value(_stateList, _i))
                    {
                        if (object_is(object_index, _interactiveObjectGlobal))
                            scr_guiInteractiveEventPerform(id, _mouseStateWheelGlobal);
                    }
                }
            }
            
            if (_mouseStateMoveGlobal != -4)
            {
                var _stateList = ds_list_find_value(interactiveList, _mouseStateMoveGlobal);
                var _stateListSize = ds_list_size(_stateList);
                
                for (var _i = 0; _i < _stateListSize; _i++)
                {
                    with (ds_list_find_value(_stateList, _i))
                    {
                        if (object_is(object_index, _interactiveObjectGlobal))
                            scr_guiInteractiveEventPerform(id, _mouseStateMoveGlobal);
                    }
                }
            }
        }
    }
}
