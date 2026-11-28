function scr_dialog_log(arg0)
{
    with (render)
    {
        if (__is_undefined(arg0))
            ds_list_add(historyPlainTextList, "Phrase not found");
        else
            ds_list_add(historyPlainTextList, arg0);
    }
}

function scr_dialogue_log_add(arg0, arg1, arg2)
{
    with (render)
    {
        ds_list_add(historySpeakerList, [arg0, arg1]);
        ds_list_add(historyPlainTextList, string(arg2 ?? "Phrase not found"));
    }
}
