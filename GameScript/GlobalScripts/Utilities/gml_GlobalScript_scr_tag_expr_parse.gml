global.__text_tag_macros = 
{
    Villages: "osbrook|mannshire|denbrie",
    NonVigmar: "!vigmar"
};
global.__scr_tag_expr_parse__static__build_expr = undefined;
global.__scr_tag_expr_parse__static__parse = undefined;
global.__scr_tag_expr_parse_input = undefined;

function scr_tag_expr_parse(arg0)
{
    static __process_string = function(arg0)
    {
        static __parse = function()
        {
            static __process = global.__scr_tag_expr_parse__static__parse;
            
            static __submit = function(arg0)
            {
                global.__scr_tag_expr_parse_input = arg0;
            };
            
            var _input = global.__scr_tag_expr_parse_input;
            _input = string_trim_start(_input);
            var _first = string_char_at(_input, 1);
            var _result = undefined;
            
            if (_first == "!")
            {
                _input = string_delete(_input, 1, 1);
                __submit(_input);
                var _next = __process();
                _result = [_first, [_next]];
            }
            else
            {
                var _endpos = string_pos("&", _input);
                
                if (_endpos == 0)
                    _endpos = string_length(_input) + 1;
                
                var _slice = string_trim(string_copy(_input, 1, _endpos - 1));
                
                if (string_length(_slice) == 0)
                {
                    __submit(_input);
                    return undefined;
                }
                
                if (variable_struct_exists(global.__text_tag_macros, _slice))
                {
                    _input = string_replace(_input, _slice, variable_struct_get(global.__text_tag_macros, _slice));
                    __submit(_input);
                    return __process();
                }
                
                _input = string_delete(_input, 1, _endpos);
                __submit(_input);
                _result = _slice;
            }
            
            if (is_string(_result) && string_pos(",", _result) != 0)
            {
                var _parts = string_split(_result, ",", true, infinity);
                var _element_count = array_length(_parts);
                var _elements = array_create(_element_count, undefined);
                var _current = global.__scr_tag_expr_parse_input;
                var i = _element_count - 1;
                
                while (i >= 0)
                {
                    __submit(_parts[i]);
                    _elements[i] = __process();
                    i--;
                }
                
                _result = ["OR", _elements];
                __submit(_current);
            }
            
            return _result;
        };
        
        var _last_input = global.__scr_tag_expr_parse_input;
        global.__scr_tag_expr_parse_input = arg0;
        global.__scr_tag_expr_parse__static__parse = __parse;
        var _tokens = [];
        
        while (string_length(arg0) > 0)
        {
            var _result = __parse();
            
            if (__is_undefined(_result))
                break;
            
            array_push(_tokens, _result);
        }
        
        global.__scr_tag_expr_parse_input = _last_input;
        array_reverse_ext(_tokens);
        return _tokens;
    };
    
    static __build_expr = function(arg0, arg1 = false)
    {
        static __build = global.__scr_tag_expr_parse__static__build_expr;
        
        var _tk = array_pop(arg0);
        
        if (array_length(arg0) == 0)
            arg1 = true;
        
        if (_tk == undefined)
            return undefined;
        
        if (is_array(_tk))
        {
            var _type = _tk[0];
            var _body = _tk[1];
            
            if (_type == "OR")
            {
                var _count = array_length(_body);
                var _operands = array_create(_count, undefined);
                var i = _count - 1;
                
                while (i >= 0)
                {
                    _operands[i] = _body[_count - i - 1];
                    i--;
                }
                
                var _result = [];
                
                while (array_length(_operands) > 0)
                {
                    var _function = __build(_operands, true);
                    
                    if (_function != undefined)
                        array_push(_result, _function);
                }
                
                return method(
                {
                    list: _result,
                    is_not: false
                }, function(arg0, arg1)
                {
                    var _count = array_length(list);
                    
                    for (var i = 0; i < _count; i++)
                    {
                        var _method = list[i];
                        var _struct = method_get_self(_method);
                        
                        if (variable_struct_exists(_struct, "is_not"))
                            _struct.is_not = is_not;
                        
                        if (_method(arg0, arg1))
                            return true;
                    }
                    
                    return false;
                });
            }
            else if (_type == "!")
            {
                var _next = __build(_body, arg1);
                
                if (_next == undefined)
                    return undefined;
                
                if (is_method(_next))
                {
                    var _struct = method_get_self(_next);
                    
                    if (variable_struct_exists(_struct, "is_not"))
                    {
                        _struct.is_not ^= 1;
                        return _next;
                    }
                }
                
                return method(
                {
                    next: _next
                }, function(arg0, arg1)
                {
                    return !next(arg0, arg1);
                });
            }
        }
        else
        {
            if (_tk == "any")
            {
                if (arg1)
                {
                    return function(arg0, arg1)
                    {
                        if (arg1)
                            return false;
                        
                        return true;
                    };
                }
                
                _next = __build(arg0);
                
                if (_next == undefined)
                    return undefined;
                
                return method(
                {
                    next: _next
                }, function(arg0, arg1)
                {
                    return next(arg0, arg1);
                });
            }
            
            var _next = arg1 ? undefined : __build(arg0);
            
            if (_next == undefined && !arg1)
                return undefined;
            
            return method(
            {
                substr: _tk,
                next: _next,
                is_not: false
            }, function(arg0, arg1)
            {
                return scr_tag_expr_evaluate(arg0, arg1);
            });
        }
        
        __show_debug_message("Unhandled: " + string(_tk));
        show_error("Unhandled tag expression token.", true);
    };
    
    global.__scr_tag_expr_parse__static_functon_info = {};
    global.__scr_tag_expr_parse__static__build_expr = __build_expr;
    var _tokens = __process_string(arg0);
    var _expressions = [];
    
    while (array_length(_tokens) > 0)
    {
        var _expr = __build_expr(_tokens);
        
        if (_expr != undefined)
            array_push(_expressions, _expr);
    }
    
    switch (array_length(_expressions))
    {
        case 0:
            return function()
            {
                return false;
            };
        
        case 1:
            return method(
            {
                expression: _expressions[0]
            }, function(arg0, arg1 = false)
            {
                if (arg0 == undefined)
                    return false;
                
                return expression(arg0, arg1);
            });
        
        case 2:
            return method(
            {
                expressions: _expressions
            }, function(arg0, arg1 = false)
            {
                if (arg0 == undefined)
                    return false;
                
                return expressions[0](arg0, arg1) && expressions[1](arg0, arg1);
            });
        
        case 3:
            return method(
            {
                expressions: _expressions
            }, function(arg0, arg1 = false)
            {
                if (arg0 == undefined)
                    return false;
                
                return expressions[0](arg0, arg1) && expressions[1](arg0, arg1) && expressions[2](arg0, arg1);
            });
        
        case 4:
            return method(
            {
                expressions: _expressions
            }, function(arg0, arg1 = false)
            {
                if (arg0 == undefined)
                    return false;
                
                return expressions[0](arg0, arg1) && expressions[1](arg0, arg1) && expressions[2](arg0, arg1) && expressions[3](arg0, arg1);
            });
        
        default:
            return method(
            {
                expressions: _expressions
            }, function(arg0, arg1 = false)
            {
                if (arg0 == undefined)
                    return false;
                
                var _count = array_length(expressions);
                
                for (var i = 0; i < _count; i++)
                {
                    if (!expressions[i](arg0, arg1))
                        return false;
                }
                
                return true;
            });
    }
}

function scr_tag_expr_evaluate(arg0, arg1)
{
    var _count = max(1, string_count(", ", substr));
    var _l_kind = scr_tag_expr_get_kind(arg0);
    var _had_mismatched_types = false;
    var _result = false;
    
    for (var i = _count; i >= 0; i--)
    {
        var _str = (_count > 1) ? string_extract(substr, ", ", i) : substr;
        
        if (_l_kind != scr_tag_expr_get_kind(_str))
        {
            if (_count == 1)
                return false;
        }
        else if ((_str == "any" && !arg1) || _str == arg0)
        {
            _result = __is_undefined(next) || next(arg0, arg1);
            break;
        }
    }
    
    return _result != is_not;
}

function scr_tag_expr_get_kind(arg0)
{
    if (arg0 == "human" || arg0 == "elf" || arg0 == "dwarf")
        return UnknownEnum.Value_1;
    
    if (string_starts_with(arg0, "npc_"))
        return UnknownEnum.Value_2;
    
    return UnknownEnum.Value_0;
}

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_2
}
