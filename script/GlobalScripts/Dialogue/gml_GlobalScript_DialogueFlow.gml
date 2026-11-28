function scr_dialogue_advance(arg0, arg1)
{
    if (variable_global_exists("__smh_scr_dialogue_advance"))
    {
        if (global.__smh_scr_dialogue_advance)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_dialogue_advance", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (arg1 == undefined)
        arg1 = true;
    
    if (live_call(arg0, arg1))
        return global.live_result;
    
    with (render)
        scr_guiContainerChildrenDestroy(buttonsContainer);
    
    if (string_starts_with(arg0, "~"))
        arg0 = string_replace(string_replace(string_replace(arg0, "~g~", ""), "~r~", ""), "~/~", "");
    
    try
    {
        var _options = [];
        var _is_continue = false;
        var _return = false;
        var _text = "N/A";
        var _is_instruction = scr_dialogue_fragment_is(arg0, "script");
        var _execflag_normal = UnknownEnum.Value_44;
        var _npc_kept_talking = false;
        var _extra_options = line_options_extra;
        debug_print("Current topic:", arg0);
        topic = arg0;
        is_text_changed = false;
        scr_dialogue_context_set(dialog_id);
        
        if (arg0 == "chat")
        {
            var _has_rumor = scr_dialogue_prepare_rumor();
            
            if (!_has_rumor)
            {
                with (owner)
                {
                    var _news_left = scr_npc_get_global_info("news_left");
                    debug_print("News left", _news_left);
                    
                    if (_news_left > 0)
                    {
                        ds_list_insert(news_list, 0, ds_list_find_value(chat_list, _news_left));
                        scr_npc_set_global_info("news_left", _news_left - 1);
                    }
                }
            }
        }
        else if (arg0 == "learn" && scr_npc_can_study(owner))
        {
            if (scr_dialogue_check_money(250))
            {
                with (owner)
                {
                    var _lines = scr_skill_branch_study_answer(skill_branch_array);
                    
                    for (var i = 0; i < array_length(_lines); i++)
                        array_push(_extra_options, _lines[i]);
                    
                    if (!scr_array_contains(_extra_options, "learn_exit"))
                        array_push(_extra_options, "learn_exit");
                }
            }
            else
            {
                array_push(_extra_options, "learn_nomoney");
            }
        }
        else if (is_string(arg0))
        {
            if (scr_dialogue_fragment_spec_check(arg0, "rent_index"))
            {
                var _value = scr_dialogue_fragment_spec_get_extra(arg0, "rent_index");
                var _index = scr_string_try_parse_const(_value);
                scr_dialogue_variable_set("RentOptionIndex", _value);
            }
            
            if (scr_dialogue_fragment_spec_check(arg0, "raise"))
                scr_dialogue_fragment_check_raise_flag(arg0);
        }
        
        var _flags = UnknownEnum.Value_12;
        
        if (!_is_instruction)
            _flags |= UnknownEnum.Value_32;
        
        var _next = dialogue_fragment_flow_next(arg0, _flags);
        debug_print("Next 1", _next);
        
        if (block_event)
        {
            block_event = false;
            exit;
        }
        
        if (is_array(_next) && array_length(_next) == 1)
            _next = _next[0];
        
        if ((scr_dialogue_fragment_is(_next, "end") && !scr_dialogue_fragment_is(topic, "end")) || scr_dialogue_fragment_is(topic, "end") || dialogue_ended)
        {
            if (scr_dialogue_exit_context())
            {
                debug_print("Context popped");
                exit;
            }
            
            debug_print(global.dialogue_current.RootFragment, "End reached. Destroying.", topic, _next);
            dialogue_ended = true;
            scr_dialogue_flow_abrupt_voiceover();
            
            if (!scr_is_cutscene())
                instance_destroy();
            
            exit;
        }
        
        if (scr_dialogue_fragment_spec_check(arg0, "set_camera"))
            scr_dialogue_control_camera(arg0);
        
        if (scr_dialogue_fragment_spec_check(_next, "hub"))
            _next = dialogue_fragment_flow_next(_next, _flags);
        
        if (!is_array(_next))
        {
            _text = _next;
            var _speaker = dialogue_get_speaker(_next);
            current_speaker = _speaker;
            _next = dialogue_fragment_flow_next(_text, _execflag_normal);
            
            if (is_array(_next))
            {
                _options = [];
                
                for (var i = 0; i < array_length(_next); i++)
                    array_push(_options, _next[i]);
            }
            else
            {
                _is_continue = false;
                
                if (_speaker != "Player" && dialogue_get_speaker(_next) != "Player")
                    _is_continue = true;
                
                _options = [_next];
            }
        }
        else
        {
            if (scr_dialogue_fragment_is(arg0, "text") && dialogue_get_speaker(arg0) != "Player")
                _text = arg0;
            
            _options = [];
            
            for (var i = 0; i < array_length(_next); i++)
                array_push(_options, _next[i]);
        }
        
        if (!scr_dialogue_fragment_is(_text, "text"))
        {
            debug_print("Current text isn't a text fragment.", _text);
            scr_dialogue_control_cutscene_start(_text);
            
            if (!scr_dialogue_fragment_spec_check(_text, "hub"))
                return scr_dialogue_advance(_text);
            else
                _text = "N/A";
        }
        
        if (global.dialogue_fragment_flow_next_did_jump)
            _is_continue = false;
        
        if (_is_continue || is_monologue)
        {
            if (__is_undefined(_next))
                _next = "@dialogue_end";
            
            if (scr_dialogue_fragment_is(_next, "end") || scr_dialogue_fragment_spec_check(_next, "action"))
                _options = [_next];
            else
                _options = [_text];
            
            if (text_wrap_max_number == 0)
            {
                if (dialogue_get_speaker(_next) != "Player" && !scr_dialogue_fragment_spec_check(_next, "generic"))
                    _npc_kept_talking = true;
            }
            else
            {
                _is_continue = false;
            }
        }
        
        if (array_length(_extra_options) > 0)
            array_copy(_options, 0, _extra_options, 0, array_length(_extra_options));
        
        line_options_extra = [];
        var _current_key = dialogue_fragment_get_alias_key(text_fragment) ?? text_fragment;
        var _next_key = dialogue_fragment_get_alias_key(_text) ?? _text;
        
        if (arg1 && !_return && _text != "N/A" && _current_key != _next_key)
        {
            scr_dialogue_set_text(_text);
            
            if (text_wrap_number < text_wrap_max_number)
            {
                text_wrap_options = _options;
                text_wrap_npctalk = _npc_kept_talking;
                text_wrap_continue = _is_continue;
                _options = ["next"];
            }
        }
        
        dialogue_create_option_buttons(_options, _npc_kept_talking, _is_continue);
    }
    catch (e)
    {
        var _stacktrace = "";
        _stacktrace = "\n\nStacktrace:\n\n" + string_join_ext("\n", e.stacktrace);
        debug_print(e.longMessage);
        debug_print(_stacktrace);
        
        if (instance_exists(o_dialogue_auto_test))
        {
            print_e(_stacktrace);
            print_e("Error:", e.message);
        }
        else
        {
            show_error_message("DIALOGUE SYSTEM CRASH", e.longMessage + _stacktrace);
        }
        
        instance_destroy(o_dialogue);
        scr_cutscene_stop();
    }
    
    with (o_dialogRender)
    {
        surfaceDraw = other.is_activate;
        event_user(0);
    }
    
    with (o_dialogue_mask)
        visible = other.is_activate;
}

function scr_dialogue_set_text(arg0)
{
    if (variable_global_exists("__smh_scr_dialogue_set_text"))
    {
        if (global.__smh_scr_dialogue_set_text)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "scr_dialogue_set_text", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    var _text = scr_dialogue_fragment_strip_hash(arg0);
    
    if (scr_dialogue_variable_get("ForceReturnOverGreeting") && _text == "greeting")
    {
        scr_dialogue_variable_set("ForceReturnOverGreeting", false);
        arg0 = "return";
        _text = arg0;
    }
    
    text_fragment = arg0;
    
    if (_text != "return" && !scr_dialogue_fragment_spec_check(arg0, "generic"))
    {
        debug_print("Mark displayed line as complete (" + arg0 + ")");
        scr_dialogue_complete(arg0, true);
    }
    
    if (scr_dialogue_fragment_spec_check(arg0, "set_camera"))
        scr_dialogue_control_camera(arg0);
    
    if (scr_dialogue_fragment_spec_check(arg0, "raise"))
        scr_dialogue_fragment_check_raise_flag(arg0);
    
    var _actor = gml_Script_scr_bounty_revamp_dialogue_get_avatar(arg0, speaker_instance);
    
    if (!__is_undefined(_actor))
    {
        avatar = _actor[0];
        name = _actor[1];
    }
    else
    {
        debug_print("Undefined actor:", instance_exists(speaker_instance) ? object_get_name(speaker_instance.object_index) : "(N/A)");
    }
    
    if (_text == "greeting")
    {
        full_text = scr_npc_greeting();
    }
    else if (_text == "NPC_CHAT" || _text == "NPC_RUMOR_PAID")
    {
        var _chat_list = owner.news_list;
        
        if (ds_list_size(_chat_list))
        {
            full_text = ds_list_find_value(_chat_list, 0);
            scr_news_delete();
            
            if (__is_undefined(full_text))
                full_text = "N/A";
        }
        else
        {
            full_text = dialogue_get_string("no_chat");
        }
    }
    else if (_text == "NPC_LEARN")
    {
        _text = scr_skill_branch_get_npc_line();
        full_text = dialogue_get_string(_text);
    }
    else
    {
        full_text = dialogue_get_string(arg0);
    }
    
    var _snd = dialogue_get_sound(arg0);
    
    if (dialogue_voice != -1 && audio_is_playing(dialogue_voice))
        audio_stop_sound(dialogue_voice);
    
    if (!__is_undefined(_snd) && audio_exists(_snd))
        dialogue_voice = _snd;
    
    if (!__is_undefined(full_text))
    {
        full_text = scr_dialog_text_choose_gender(full_text);
        full_text = scr_dialogue_apply_text_variables(arg0, full_text);
        
        if (is_string(variable_struct_get(owner, "rumor_id")))
        {
            var _rumor_id = owner.rumor_id;
            var _rumor_key = _rumor_id + string(owner.rumor_variant);
            var _rumor_name = ds_map_find_value(global.rumor_name, _rumor_key);
            
            if (__is_undefined(_rumor_name) || instance_is(owner, 1608))
            {
                var _key = scr_npc_get_rumor_location_title_key(owner, _rumor_key, true);
                _rumor_name = ds_map_find_value(global.location_titles, _key);
            }
            
            if (__is_undefined(_rumor_name))
                _rumor_name = "[" + string(_rumor_key) + " NOT FOUND]";
            
            full_text = scr_replace_contract_text(full_text, _rumor_name, "%location%");
        }
        
        if (instance_exists(o_player))
            full_text = scr_replace_contract_text(full_text, o_player.name, "%name%");
        
        text = scr_dialog_text_wrap(full_text);
    }
    else
    {
        text = string(arg0);
    }
    
    scr_dialogue_control_cutscene_start(arg0);
    alarm[1] = 2;
    is_text_changed = true;
}

function dialogue_create_option_buttons(arg0, arg1, arg2)
{
    if (variable_global_exists("__smh_dialogue_create_option_buttons"))
    {
        if (global.__smh_dialogue_create_option_buttons)
        {
            global.__sma = array_create(argument_count);
            
            for (global.__smi = 0; global.__smi < argument_count; global.__smi++)
                global.__sma[global.__smi] = argument[global.__smi];
            
            global.__smr = string_concat("__stonemod_script__", "dialogue_create_option_buttons", global.__sma);
            
            if (is_array(global.__smr))
                return global.__smr[0];
        }
    }
    
    if (live_call(arg0, arg1, arg2))
        return global.live_result;
    
    var _count = array_length(arg0);
    
    if (is_chat && (_count <= 0 || (_count == 1 && scr_dialogue_fragment_is(arg0[0], "end"))))
    {
        if (text_wrap_number >= text_wrap_max_number)
        {
            arg0 = [scr_dialogue_get_root_name()];
            _count = 1;
            chat_text = "N/A";
            is_chat = false;
        }
    }
    
    debug_print("List:", arg0);
    scr_dialogue_sort_options(arg0);
    var _control_list = {};
    
    for (var j = 0; j < array_length(arg0); j++)
    {
        var _option = arg0[j];
        
        if (scr_dialogue_fragment_is(_option, "end"))
            _option = "leave";
        
        if (scr_dialogue_fragment_spec_check(_option, "generic") && !scr_dialogue_fragment_spec_check(_option, "omitted"))
            _option = scr_dialogue_fragment_strip_hash(_option);
        
        if (variable_struct_exists(_control_list, _option))
            array_delete(arg0, j--, 1);
        else
            variable_struct_set(_control_list, _option, true);
    }
    
    _count = array_length(arg0);
    debug_print("List (worked):", arg0);
    var _had_exit_option = false;
    var _option_count = 0;
    var _force_seen_options = false;
    
    repeat (2)
    {
        var _answer_index = 0;
        
        repeat (_count)
        {
            var _option_key = arg0[_answer_index];
            var _func = _option_key;
            var _is_text = true;
            var _funcg = scr_dialogue_fragment_strip_hash(_func);
            var _color = 16777215;
            var _is_seen = false;
            var _line = _func;
            
            if (_funcg == "learn" && !scr_npc_can_study(owner))
            {
                debug_print("Can't study skills from this NPC");
                _answer_index++;
            }
            else
            {
                global.dialogue_fragment_flow_next_did_jump = false;
                
                if (!is_monologue)
                {
                    if (arg1 || _funcg == "next")
                        _line = "return";
                    else if (arg2 || _funcg == "return")
                        _line = "continue";
                    
                    var _after = dialogue_fragment_flow_next(_func, UnknownEnum.Value_33);
                    _is_seen = dialogue_fragment_check_player_line_skippable(_func);
                    
                    if (_is_seen)
                    {
                        if (!global.is_devinfo && !global.dialogue_conditonless_mode && !_force_seen_options)
                        {
                            if (_count > 1)
                            {
                                debug_print(_func, "is seen, skipped");
                                _answer_index++;
                                continue;
                            }
                            else
                            {
                                debug_print(_func, "is seen, but not skipped, as it's the only option");
                            }
                        }
                        
                        _color = 10066329;
                    }
                    
                    if (is_array(_after))
                        _is_text = false;
                    
                    if (scr_dialogue_fragment_is(_func, "hub") || !scr_dialogue_fragment_is(_func, "text"))
                    {
                        _line = "continue";
                        
                        if (scr_dialogue_fragment_is(_after, "end"))
                            _line = "custom_leave";
                        
                        _is_text = false;
                    }
                    
                    if (scr_dialogue_fragment_is_generic(_func, "back") || scr_dialogue_fragment_spec_check(_funcg, "generic"))
                    {
                        _is_text = false;
                        
                        if (_funcg == "back" && _count == 1)
                            _line = "continue";
                    }
                    
                    if (_funcg == "@dialogue_end")
                        _line = "leave";
                    
                    if (scr_dialogue_fragment_is_generic(_func, "leave") && !scr_dialogue_fragment_spec_check(_func, "omitted"))
                        _func = "@dialogue_end";
                }
                else
                {
                    _line = "custom_continue";
                }
                
                var _line_key;
                
                if (dialogue_fragment_has_alias_key(_line))
                    _line_key = dialogue_fragment_get_alias_key(_line);
                else
                    _line_key = scr_dialogue_fragment_strip_hash(_line);
                
                _line = dialogue_get_string(_line, true);
                
                if (__is_undefined(_line))
                    _line = _line_key;
                
                if (scr_dialogue_fragment_spec_check(_line_key, "rent_index"))
                {
                    var _value = scr_dialogue_fragment_spec_get_extra(_line_key, "rent_index");
                    
                    if (is_string(_value))
                    {
                        var _index = scr_string_try_parse_const(_value);
                        
                        if (is_numeric(_index))
                        {
                            var _price = array_get(scr_innkeeper_get_bed_price(_index), 0);
                            scr_dialogue_set_text_variable(_line_key, "price", _price);
                        }
                    }
                }
                
                if (_funcg == "trade")
                {
                    _color = make_color_rgb(205, 195, 141);
                }
                else if (_funcg == "tradeVogt")
                {
                    _color = make_color_rgb(205, 195, 141);
                    _func = "trade";
                }
                else if (_funcg == "paidRumor_pay")
                {
                    _line = scr_replace_contract_text(_line, 25, "%price%");
                }
                else if (_funcg == "rumorsFenceAgree_pc")
                {
                    _line = scr_replace_contract_text(_line, owner.rumorPrice, "%price%");
                }
                else if (string_starts_with(_funcg, "learn_") && _line == _funcg)
                {
                    _line = scr_player_answer(_funcg);
                }
                
                if (global.is_devinfo)
                {
                    var _fname = string_replace_all(_func, "000", ".");
                    var _prefix = -1;
                    
                    if (_funcg == "chat" && instance_is(owner, 4563))
                    {
                        with (owner)
                        {
                            var _news_left = scr_npc_get_global_info("news_left");
                            
                            if (is_string(rumor_id) && rumor_id != "")
                            {
                                _prefix = "rumor: " + string(rumor_id);
                                
                                if (paidRumor)
                                    _prefix = "paid " + _prefix;
                            }
                            else
                            {
                                _prefix = "news_left: " + string(_news_left);
                            }
                        }
                    }
                    else
                    {
                        _prefix = string(_fname);
                    }
                    
                    if (is_string(_prefix))
                        _line = "[" + _prefix + "] " + _line_key + " : " + string(_line);
                }
                
                _line = scr_dialogue_apply_text_variables(_func, _line);
                var _danger = 0;
                
                if (string_starts_with(_func, "contractGet"))
                {
                    var _contract_key = _func;
                    var _contract_map = variable_struct_get(contract_refs, _contract_key);
                    
                    if (!__is_undefined(_contract_map))
                        _danger = ds_map_find_value(_contract_map, "Dungeon_Danger") ?? 0;
                }
                
                if (string_starts_with(_func, "~"))
                    _func = string_replace(string_replace(string_replace(_func, "~g~", ""), "~r~", ""), "~/~", "");
                
                with (scr_create_contract_button(_line, _func))
                {
                    answer_number = _answer_index;
                    textColor = _color;
                    is_text = _is_text;
                    is_continue = arg2;
                    dangerLevel = _danger;
                    
                    if (_line_key == "continue" || _line_key == "custom_continue")
                        is_continue = true;
                    
                    if (scr_dialogue_get_option_lock(_func))
                        canPress = false;
                    
                    _option_count++;
                }
                
                _answer_index++;
            }
        }
        
        if (_option_count != 0)
            break;
        
        _force_seen_options = true;
    }
}

function scr_dialogue_flow_process_randomize_option(arg0)
{
    var _next = dialogue_fragment_get_next(arg0);
    
    if (!is_array(_next))
    {
        if (scr_dialogue_fragment_spec_check(_next, "hub"))
            _next = dialogue_fragment_get_next(_next);
        
        if (!is_array(_next))
            return _next;
    }
    
    var _options = scr_dialogue_flow_process_options(_next);
    var _option_count = array_length(_options);
    var _weighted_options = [];
    var _weight_high = 0;
    var _weight_low = 0;
    var i = _option_count - 1;
    
    while (i >= 0)
    {
        var _option = _options[i];
        var _weight = 0;
        
        if (dialogue_fragment_check_player_line_skippable(_option))
        {
        }
        else
        {
            if (scr_dialogue_fragment_spec_check(_option, "weight"))
            {
                var _param_raw = scr_dialogue_fragment_spec_get_extra(_option, "weight");
                var _param = scr_string_try_parse_const(_param_raw);
                
                if (is_numeric(_param))
                    _weight = real(_param);
            }
            
            _weight_high = max(_weight_high, _weight);
            _weight_low = min(_weight_low, _weight);
            array_push(_weighted_options, [_option, _weight]);
        }
        
        i--;
    }
    
    var _rolled_weight = irandom_range(_weight_low, _weight_high);
    var _shuffled_options = array_shuffle(_weighted_options);
    _option_count = array_length(_shuffled_options);
    var _result_option = undefined;
    i = _option_count - 1;
    
    while (i >= 0)
    {
        var _weighted_option = _weighted_options[i];
        var _option = _weighted_option[0];
        var _weight = _weighted_option[1];
        
        if (_weight > _rolled_weight || _result_option == undefined)
            _result_option = _option;
        
        i--;
    }
    
    debug_print("Randomizer result:", _result_option);
    return _result_option;
}

function scr_dialogue_flow_play_voiceover()
{
    if (audio_exists(dialogue_voice))
        audio_play_sound(dialogue_voice, 1, 0);
}

function scr_dialogue_flow_abrupt_voiceover()
{
    if (dialogue_voice != -1 && audio_is_playing(dialogue_voice))
        audio_stop_sound(dialogue_voice);
}

function scr_dialogue_process_text_unwrap_actions(arg0, arg1)
{
    if (arg0 == "sceneDarrel100Loyalty03" && text_wrap_number == 1)
    {
        with (owner)
            scr_npc_change_animation(2161, 1, image_xscale);
    }
    else if (arg0 == "vineryThiefFight01" && text_wrap_number == 1)
    {
        with (owner)
            scr_npc_change_animation(1041, 1, image_xscale);
    }
}

enum UnknownEnum
{
    Value_12 = 12,
    Value_32 = 32,
    Value_33,
    Value_44 = 44
}
