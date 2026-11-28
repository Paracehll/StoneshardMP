var _keyboardX = keyboard_check_pressed(vk_right) - keyboard_check_pressed(vk_left);
var _keyboardY = keyboard_check_pressed(vk_up) - keyboard_check_pressed(vk_down);
var _keyboardIndicator = keyboard_check(ord("I"));
var _keyboardText = keyboard_check(ord("T"));
var _keyboardCopy = keyboard_check(ord("C"));

if (_keyboardCopy)
{
    if (unit != -4)
    {
        var _clipboard = copyTemplate;
        
        with (unit)
        {
            _clipboard = string_replace_all(_clipboard, "/*INDICATOR_ARRAY*/", string(indicatorOffset[0]) + ", " + string(indicatorOffset[1]));
            _clipboard = string_replace_all(_clipboard, "/*TEXT_ARRAY*/", string(textOffset[0]) + ", " + string(textOffset[1]));
        }
        
        clipboard_set_text(_clipboard);
    }
    
    exit;
}

if (_keyboardIndicator)
{
    with (unit)
    {
        indicatorOffset[0] += _keyboardX;
        indicatorOffset[1] += _keyboardY;
    }
    
    exit;
}

if (_keyboardText)
{
    with (unit)
    {
        textOffset[0] += _keyboardX;
        textOffset[1] += _keyboardY;
    }
    
    exit;
}

if (_keyboardX != 0)
{
    if (unit != -4)
    {
        instance_destroy(unit);
        instance_destroy(o_unit_text);
        instance_destroy(o_unit_state_indicator);
        unit = -4;
    }
    
    unitSpritesArrayIndex = clamp(unitSpritesArrayIndex + _keyboardX, 0, unitSpritesArrayLength - 1);
    var _unitSpriteIndex = unitSpritesArray[unitSpritesArrayIndex];
    var _x = scr_round_cell(mouse_x) + 130 + 13;
    var _y = scr_round_cell(mouse_y) + 13;
    unit = instance_create_depth(_x, _y, -_y, o_textIndicatorSampler, 
    {
        sprite_index: _unitSpriteIndex
    });
    
    with (unit)
    {
        sprite_index = _unitSpriteIndex;
        scr_voice_text("TEST TEST TEST TEST TEST TEST TEST TEST");
        
        with (scr_stateIndicatorCreate(5644, id))
        {
            sideX = 0;
            sideY = 0;
        }
        
        with (scr_stateIndicatorCreate(5644, id))
        {
            sideX = 2;
            sideY = 0;
        }
        
        with (scr_stateIndicatorCreate(5644, id))
        {
            sideX = 0;
            sideY = 2;
        }
        
        with (scr_stateIndicatorCreate(5644, id))
        {
            sideX = 2;
            sideY = 2;
        }
    }
    
    exit;
}
