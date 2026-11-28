blockGUI = scr_guiCreateSimple(global.guiBaseContainerVisible, 6850, -12500);

with (o_inventory)
    event_user(2);

with (o_skillmenu)
    event_user(2);

with (o_character_panel)
    event_user(2);

with (oCamera)
{
    ignoreMenusBackground = true;
    ignoreInvisibleSkills = true;
    ignoreCutscene = true;
    ignoreGUI = true;
}

if (global.fog)
    scr_console_command("fog");

if (global.UI_is_on)
    scr_console_command("gui");

textMap = __dsDebuggerMapCreate();
state = 0;
currentIndex = 0;
currentInstance = -4;
instancesArray = [];
instancesArrayLength = 0;
inputValue = 0;
enterValue = false;
cancelValue = false;

instanceDepthUpdate = function(arg0, arg1)
{
    var _depthDataArray = instanceDepthGetData(arg0);
    
    if (_depthDataArray == -1)
        exit;
    
    var _depthVariableName = _depthDataArray[0];
    var _depthComponentsArray = _depthDataArray[1];
    var _depthComponentsArrayLength = array_length(_depthComponentsArray);
    var _depthValue = 0;
    
    for (var _i = 0; _i < _depthComponentsArrayLength; _i += 2)
    {
        var _componentVariableName = _depthComponentsArray[_i];
        var _componentVariableValue = _depthComponentsArray[_i + 1];
        
        switch (_componentVariableName)
        {
            case "y":
                _depthValue += (variable_instance_get_ext(arg0, "y", 0) * _componentVariableValue);
                break;
            
            case "modifier":
                _depthValue += (_componentVariableValue + arg1);
                break;
            
            case "edit":
                _depthValue += (_componentVariableValue + arg1);
                break;
        }
    }
    
    variable_instance_set(arg0, _depthVariableName, _depthValue);
    instanceDepthClipboardUpdate(arg0);
};

instanceDepthClipboardUpdate = function(arg0)
{
    var _depthString = instanceDepthGetString(arg0);
    
    if (_depthString == "N/A")
        clipboard_set_text("");
    else
        clipboard_set_text(_depthString);
};

instanceDepthGetString = function(arg0)
{
    var _depthDataArray = instanceDepthGetData(arg0);
    
    if (_depthDataArray == -1)
        return "N/A";
    
    var _depthVariableName = _depthDataArray[0];
    var _depthComponentsArray = _depthDataArray[1];
    var _depthComponentsArrayLength = array_length(_depthComponentsArray);
    var _string = _depthVariableName + " = ";
    
    for (var _i = 0; _i < _depthComponentsArrayLength; _i += 2)
    {
        var _componentVariableName = _depthComponentsArray[_i];
        var _componentVariableValue = _depthComponentsArray[_i + 1];
        
        switch (_componentVariableName)
        {
            case "y":
                _string += ((_componentVariableValue == -1) ? "-y" : "y");
                break;
            
            case "modifier":
                if (_componentVariableValue != 0)
                {
                    _string += ((_componentVariableValue > 0) ? " + " : " - ");
                    _string += string(abs(_componentVariableValue));
                }
                
                break;
            
            case "edit":
                _string += string(_componentVariableValue);
                break;
        }
    }
    
    _string += ";";
    return _string;
};

instanceDepthGetVariableName = function(arg0)
{
    var _variablesArray = ["start_depth", "startdepth", "depth_add", "depth_offset", "depth_luft", "depthshift"];
    var _variablesArrayLength = array_length(_variablesArray);
    var _variableName = "N/A";
    
    for (var _v = 0; _v < _variablesArrayLength; _v++)
    {
        var _targetVariableName = _variablesArray[_v];
        
        if (variable_instance_exists(arg0, _targetVariableName))
        {
            _variableName = _targetVariableName;
            break;
        }
    }
    
    return _variableName;
};

instanceDepthGetData = function(arg0)
{
    var _variableName = instanceDepthGetVariableName(arg0);
    
    if (_variableName != "N/A")
        return [_variableName, ["edit", variable_instance_get_ext(arg0, _variableName, 0)]];
    
    with (arg0)
    {
        var _depthBase = -y;
        var _depthModifier = depth - _depthBase;
        var _depth = _depthBase + _depthModifier;
        
        if (abs(depth - _depth) <= 1)
            return ["depth", ["y", -1, "modifier", _depthModifier]];
        
        _depthBase = y;
        _depthModifier = depth - _depthBase;
        _depth = _depthBase + _depthModifier;
        
        if (abs(depth - _depth) <= 1)
            return ["depth", ["y", 1, "modifier", _depthModifier]];
        
        _depthBase = depth;
        _depthModifier = 0;
        _depth = _depthBase + _depthModifier;
        
        if (abs(depth - _depth) <= 1)
            return ["depth", ["edit", _depthBase]];
    }
    
    return -1;
};
