__show_debug_message("sight text created");

if (text != "N/A")
{
    with (o_player)
    {
        if (object_is(other.object_index, 5809))
        {
            var _formattedText = scr_actionsLogSpeechFormat(other.text);
            scr_voice_text(_formattedText);
            scr_actionsLog("readSign", [scr_actionsLogGetName(id), _formattedText]);
        }
        else
        {
            scr_voice_text(other.text);
            scr_actionsLog("speech", [scr_actionsLogGetName(id), scr_actionsLogSpeechFormat(other.text)]);
        }
    }
}
