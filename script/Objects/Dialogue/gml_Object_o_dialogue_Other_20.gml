with (render)
    scr_guiContainerChildrenDestroy(buttonsContainer);

text_wrap_number++;
text = scr_dialog_text_choose_gender(scr_dialog_text_wrap(scr_dialogue_fragment_strip_hash(full_text)));

if (text_wrap_number >= text_wrap_max_number)
{
    text_wrap_max_number = 0;
    text_wrap_number = 0;
    dialogue_create_option_buttons(text_wrap_options, text_wrap_npctalk, text_wrap_continue);
}
else
{
    var _name = scr_player_answer("return");
    
    if (global.is_devinfo)
        _name = "[" + string(text_wrap_number) + "/" + string(text_wrap_max_number) + "] " + _name;
    
    scr_dialogue_process_text_unwrap_actions(text_fragment, text_wrap_number);
    
    if (text == "")
    {
        event_user(10);
        exit;
    }
    
    with (scr_create_contract_button(_name, "next"))
    {
        textColor = 16777215;
        answer_number = 0;
        is_text = false;
    }
}

with (render)
    event_user(0);
