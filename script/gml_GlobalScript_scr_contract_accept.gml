function scr_contract_accept()
{
    with (render)
        scr_guiContainerChildrenDestroy(buttonsContainer);
    
    text = argument0;
    text = scr_dialog_text_choose_gender(text);
    scr_create_contract_button(scr_player_answer("back"), "Back");
    
    with (render)
        event_user(0);
}
