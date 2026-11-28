function DialogueLoader() constructor
{
    static read_label = function()
    {
        var _str = "";
        
        repeat (4)
            _str += chr(buffer_read(buffer, buffer_u8));
        
        return _str;
    };
    
    static read_value = function()
    {
        var _buffer = buffer;
        var _type = buffer_read(_buffer, buffer_u8);
        
        switch (_type)
        {
            case 1:
                return buffer_read(_buffer, buffer_s32);
            
            case 2:
                return strings[buffer_read(_buffer, buffer_u32)];
            
            case 5:
                return buffer_read(_buffer, buffer_u8) != 0;
            
            case 6:
                return undefined;
            
            case 3:
                var _length = buffer_read(_buffer, buffer_u16);
                var _array = array_create(_length, undefined);
                var _index = -1;
                
                repeat (_length)
                    _array[++_index] = read_value();
                
                return _array;
            
            case 4:
                var _key_count = buffer_read(_buffer, buffer_u16);
                var _struct = {};
                _index = -1;
                
                repeat (_key_count)
                {
                    var _string_id = buffer_read(_buffer, buffer_u32);
                    var _key = strings[_string_id];
                    var _value = read_value();
                    variable_struct_set(_struct, _key, _value);
                }
                
                return _struct;
            
            default:
                assert(false, "({0}/{1}) Unreachable: {2}", buffer_tell(_buffer), buffer_get_size(_buffer), _type);
        }
    };
    
    static __load_strings = function()
    {
        assert(read_label() == "STRG", "Invalid STRG chunk header");
        var _buffer = buffer;
        var _size = buffer_read(_buffer, buffer_u64);
        var _end = buffer_tell(_buffer) + _size;
        
        while (buffer_tell(_buffer) < _end)
        {
            var _id = buffer_read(_buffer, buffer_u32);
            var _string = buffer_read(_buffer, buffer_string);
            strings[_id] = _string;
        }
    };
    
    static __load_flows = function()
    {
        assert(read_label() == "DALG", "Invalid DALG chunk header");
        var _buffer = buffer;
        var _size = buffer_read(_buffer, buffer_u64);
        var _end = buffer_tell(_buffer) + _size;
        flows = read_value();
    };
    
    static __load_primary = function()
    {
        __load_strings();
        __load_flows();
        return flows;
    };
    
    static load_from_file = function(arg0, arg1 = false)
    {
        buffer = buffer_load(arg0);
        
        if (arg1)
        {
            var _compressed_buffer = buffer;
            buffer = buffer_decompress(_compressed_buffer);
            buffer_delete(_compressed_buffer);
            assert(buffer >= 0, "Buffer decompression failed");
        }
        
        return __load_primary();
    };
    
    static load_from_buffer = function(arg0)
    {
        buffer = arg0;
        return __load_primary();
    };
    
    static cleanup = function()
    {
        strings = undefined;
        flows = undefined;
        
        if (buffer == -1 || !buffer_exists(buffer))
            exit;
        
        buffer_delete(buffer);
        buffer = -1;
    };
    
    buffer = -1;
    strings = array_create(1024, undefined);
    flow = undefined;
}

function scr_dialogue_loader_init(arg0, arg1, arg2 = false)
{
    var _timer = get_timer();
    var _loader = new DialogueLoader();
    var _flows = undefined;
    
    if (arg0 == UnknownEnum.Value_0)
        _flows = script_execute(arg1);
    else if (arg0 == UnknownEnum.Value_1)
        _flows = _loader.load_from_buffer(arg1);
    
    assert(is_array(_flows), "Unexpected dialog loader data ({0})", typeof(_flows));
    
    if ((1 || global.live_warned_about_init_timeout) && arg2)
    {
        print_set_style(UnknownEnum.Value_16834047);
        print("Unable to perform dialogue hotreload - GMLive extension is disabled or the server is not available.");
        print_reset_style();
        arg2 = false;
        exit;
    }
    
    var _count = array_length(_flows);
    
    if (arg2)
        scr_dialogue_data_hotreload();
    
    var j = _count - 1;
    
    while (j >= 0)
    {
        var _flow = _flows[j];
        var _scripts = _flow.Scripts;
        var _script_keys = variable_struct_get_names(_flow.Scripts);
        var _script_count = array_length(_script_keys);
        var _script_refs = {};
        var i = _script_count - 1;
        
        while (i >= 0)
        {
            var _script_key = _script_keys[i];
            var _script_ref = variable_struct_get(_scripts, _script_key);
            variable_struct_set(_script_refs, _script_key, variable_struct_get(global.__dialogue_script_store, _script_ref));
            i--;
        }
        
        var _root_fragment = _flow.RootFragment;
        variable_struct_set(global.__dialogue_flow_data, _root_fragment, 
        {
            RootFragment: _root_fragment,
            Monologue: _flow.Monologue,
            Fragments: _flow.Fragments,
            Specs: _flow.Specs,
            Speakers: _flow.Speakers,
            Scripts: _script_refs
        });
        j--;
    }
    
    _loader.cleanup();
}

function scr_dialogue_create_live_call_script(arg0, arg1, arg2)
{
    var _dialogue = variable_struct_get(global.__dialogue_flow_data, string(arg0));
    assert(is_struct(_dialogue), "Unknown dialogue id {0}", arg0);
    var _snippet = live_snippet_create(arg2, string(arg1));
    variable_struct_set(_dialogue.Scripts, arg1, method(
    {
        snippet: _snippet
    }, function()
    {
        if (live_snippet_call(snippet))
            return global.live_result;
    }));
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_16834047 = 16834047
}
