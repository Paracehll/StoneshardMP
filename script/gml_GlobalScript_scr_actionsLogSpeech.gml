function scr_actionsLogSpeech(arg0, arg1, arg2)
{
    if (string_starts_with(arg2, "*") && string_ends_with(arg2, "*"))
    {
        arg2 = string_delete(arg2, 1, 1);
        arg2 = string_delete(arg2, string_length(arg2), 1);
        scr_actionsLog("action", [scr_actionsLogGetName(arg0), arg2]);
    }
    else
    {
        var _type = (arg1 == "player_shout") ? "shout" : "speech";
        scr_actionsLog(_type, [scr_actionsLogGetName(arg0), scr_actionsLogSpeechFormat(arg2)]);
    }
}
