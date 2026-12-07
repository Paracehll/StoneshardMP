global.__quest_definitions = {};
global.__quest_definition_groups = {};

function QuestDefinition(arg0) constructor
{
    static Task = function(arg0, arg1 = true)
    {
        var _previous = task_current;
        task_current = new QuestTaskDefinition(self, arg0);
        
        if (!__is_undefined(task_current))
            SetLocation(location_current, location_offset_x, location_offset_y);
        
        if (description != "")
            SetDescription(description);
        
        if (arg1)
        {
            var _description_key = string(arg0) + "_desc";
            
            if (is_string(ds_map_find_value(global.quest_text, _description_key)))
                SetDescription(_description_key);
        }
        
        if (is_struct(_previous))
            _previous.followup_task = task_current;
        
        array_push(task_list, task_current);
        variable_struct_set(task_map, arg0, task_current);
        return self;
    };
    
    static SetLocation = function(arg0, arg1 = 0, arg2 = 0)
    {
        with (task_current)
        {
            location_current = arg0;
            
            if (is_real(arg1))
                location_offset_x = arg1;
            
            if (is_real(arg2))
                location_offset_y = arg2;
        }
        
        return self;
    };
    
    static SetDescription = function(arg0)
    {
        description = arg0;
        
        if (is_struct(task_current))
            task_current.description = arg0;
        
        return self;
    };
    
    static SetDebugCase = function(arg0)
    {
        if (__is_undefined(task_current))
            return self;
        
        if (is_method(arg0) || script_exists(arg0))
            task_current.debug_case_callback = arg0;
        
        return self;
    };
    
    static SetBaseLocation = function(arg0, arg1 = 0, arg2 = 0)
    {
        location_current = arg0;
        location_offset_x = arg1;
        location_offset_y = arg2;
        return self;
    };
    
    static Register = function()
    {
        var _name = name;
        var _task_list = task_list;
        var _task_count = array_length(_task_list);
        var _quest_array = [];
        
        if (registered && !(0 || global.playerGridX == -4))
            print_w("Registering over an aleady existing quest definition for QuestID " + string(_name));
        
        for (var i = 0; i < _task_count; i++)
            _task_list[i].write_entry(_quest_array);
        
        scr_quest_init(name, description, _quest_array);
        registered = true;
        return self;
    };
    
    static SetGroup = function(arg0)
    {
        if (is_string(quest_group))
            scr_quest_definition_group_remove_member(quest_group, name);
        
        scr_quest_definition_group_add_member(arg0, name);
        return self;
    };
    
    static get_task = function(arg0)
    {
        return variable_struct_get(task_map, arg0);
    };
    
    name = arg0;
    description = "";
    quest_group = undefined;
    task_current = undefined;
    task_list = [];
    task_map = {};
    location_current = undefined;
    location_offset_x = 0;
    location_offset_y = 0;
    registered = false;
    
    if (scr_quest_definition_exists(arg0))
        __show_debug_message("Overwriting quest definition for QuestID " + string(arg0));
    
    variable_struct_set(global.__quest_definitions, arg0, self);
}

function QuestTaskDefinition(arg0, arg1) constructor
{
    static __creation_order = 0;
    
    static evaluate_debug_case = function()
    {
        if (is_method(debug_case_callback))
            return debug_case_callback();
        
        return undefined;
    };
    
    static write_entry = function(arg0)
    {
        var _location_array;
        
        if (!__is_undefined(location_current))
            _location_array = [location_current, location_offset_x, location_offset_y];
        else
            _location_array = [];
        
        var _offset = 1;
        array_push(arg0, name, _offset, description, _location_array);
        return arg0;
    };
    
    static toString = function()
    {
        var _location = "N/A";
        var _followup = "N/A";
        
        if (is_string(location_current))
            _location = location_current + "_" + string(location_offset_x) + ":" + string(location_offset_y);
        
        if (is_struct(followup_task))
            _followup = followup_task.name;
        
        return "{ name : " + string(name) + " , location : " + _location + " , followup_task : " + _followup + " }";
    };
    
    quest_creation_index = ++__creation_order;
    name = arg1;
    description = "";
    followup_task = undefined;
    location_current = undefined;
    location_offset_x = 0;
    location_offset_y = 0;
    debug_case_callback = undefined;
}

function scr_quest_definitions_create(arg0)
{
    if (variable_global_exists("__smh_scr_quest_definitions_create"))
    {
        if (global.__smh_scr_quest_definitions_create)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_quest_definitions_create", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    scr_init_quests();
    var _definitions = global.__quest_definitions;
    var _keys = variable_struct_get_names(_definitions);
    var _count = array_length(_keys);
    var i = _count - 1;
    
    while (i >= 0)
    {
        var _quest_id = _keys[i];
        
        if (!arg0 || !ds_map_exists(global.questsDataMap, _quest_id))
            variable_struct_get(_definitions, _quest_id).Register();
        
        i--;
    }
}

function scr_quest_definition_exists(arg0)
{
    if (variable_struct_exists(global.__quest_definitions, arg0))
        return true;
    
    return false;
}

function scr_quest_definition_get(arg0)
{
    var _quest_definition = variable_struct_get(global.__quest_definitions, arg0);
    return _quest_definition;
}

function scr_quest_definition_get_task(arg0, arg1)
{
    var _quest_definition = scr_quest_definition_get(arg0);
    
    if (__is_undefined(_quest_definition))
        return undefined;
    
    return _quest_definition.get_task(arg1);
}

function scr_quest_definition_group_exists(arg0)
{
    if (variable_struct_exists(global.__quest_definition_groups, arg0))
        return true;
    
    return false;
}

function scr_quest_definition_group_create(arg0)
{
    if (scr_quest_definition_group_exists(arg0))
        exit;
    
    variable_struct_set(global.__quest_definition_groups, arg0, []);
}

function scr_quest_definition_group_quest_exists(arg0, arg1)
{
    if (scr_quest_definition_group_exists(arg0))
        return variable_struct_exists(global.__quest_definition_groups, arg0);
    
    return false;
}

function scr_quest_definition_group_get_members(arg0)
{
    return variable_struct_get(global.__quest_definition_groups, arg0);
}

function scr_quest_definition_group_add_member(arg0, arg1)
{
    if (!scr_quest_definition_group_exists(arg0))
        scr_quest_definition_group_create(arg0);
    
    var _members = scr_quest_definition_group_get_members(arg0);
    
    if (scr_array_contains(_members, arg1))
        exit;
    
    array_push(_members, arg1);
}

function scr_quest_definition_group_remove_member(arg0, arg1)
{
    if (scr_quest_definition_group_exists(arg0))
    {
        var _members = scr_quest_definition_group_get_members(arg0);
        var _index = scr_array_get_index(_members, arg1);
        
        if (_index != -1)
        {
            array_delete(_members, _index, 1);
            return true;
        }
    }
    
    return false;
}

function scr_quest_definition_group_is_member(arg0, arg1)
{
    if (scr_quest_definition_group_exists(arg0))
    {
        var _members = scr_quest_definition_group_get_members(arg0);
        var _index = scr_array_get_index(_members, arg1);
        
        if (_index != -1)
            return true;
    }
    
    return false;
}
