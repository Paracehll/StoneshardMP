var _parent = parent;

if (!(instance_exists(_parent) && _parent.is_activate && _parent.alarm[0] <= 0) || !(is_activate && canPress))
    exit;

scr_dialogue_context_set(_parent.dialog_id);
var _func = func;
var _func_generic = scr_dialogue_fragment_strip_hash(_func);
var _continue = is_continue;
var _is_text_option = is_text;
var _button_name = name;

if (!instance_exists(o_dialogue_auto_test))
    audio_play_sound(snd_dialog_window_text_click_next_1_st, 3, 0);

_parent.answer_number = answer_number;
_parent.number = answer_number;

with (_parent)
{
    var _player = instance_find(o_player, 0);
    var _dialogue_speaker = -4;
    
    if (instance_exists(speaker_instance))
        _dialogue_speaker = speaker_instance;
    else
        _dialogue_speaker = owner;
    
    var _firstSpeaker = scr_dialogue_render_get_speaker_info(_dialogue_speaker);
    var _secondSpeaker = scr_dialogue_render_get_speaker_info(_player);
    
    if (is_text_changed)
        scr_dialogue_log_add(_firstSpeaker.name, _firstSpeaker.color, text);
    
    if (!_continue && _func_generic != "next")
        scr_dialogue_log_add(_secondSpeaker.name, _secondSpeaker.color, _button_name);
}

if (_func_generic == "next")
{
    with (parent)
        event_user(10);
    
    exit;
}
else if (_func_generic == "trade")
{
    with (parent)
        scr_dialogue_open_trade();
    
    exit;
}
else if (scr_dialogue_get_root_name() == "npc_skill_study")
{
    if (_func_generic != "learn_exit" && _func_generic != "learn_nomoney")
    {
        with (parent)
            scr_skill_branch_study_dialogue(answer_number);
    }
}

if (_func == "chat")
{
    if (scr_psy_get("ChatTime") == 0)
    {
        scr_psy_set("ChatTime", 1, "chat");
        scr_psy_change("SanityLifestyle", 1 * scr_psy_get("LifestyleSanityCoef", false, 1), "chat");
    }
}

with (o_dialogue)
{
    if (instance_is_array(owner, global.__psy_sanity_life_trade_npc))
    {
        if (scr_psy_get("SanityNPCTradeTime") == 0)
        {
            scr_psy_change("SanityLifestyle", 1 * scr_psy_get("LifestyleSanityCoef", false, 1), "npc_trade");
            scr_psy_set("SanityNPCTradeTime", 1);
        }
    }
}

with (parent)
{
    answer_fragment = _func;
    
    if (_is_text_option && !(scr_dialogue_fragment_is(_func, "end") || scr_dialogue_fragment_spec_check(_func, "generic")))
    {
        debug_print("Mark selected line as complete (" + _func + ")");
        scr_dialogue_complete(_func, true);
    }
    
    scr_dialogue_control_cutscene_start(_func);
    scr_dialogue_control_fragment_reputation(_func);
    scr_dialogue_advance(_func);
}
