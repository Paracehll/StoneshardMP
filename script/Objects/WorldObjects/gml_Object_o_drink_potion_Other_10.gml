event_inherited();

with (owner)
{
    if (visible)
    {
        scr_audio_play_at(1084);
        scr_guiAnimation(1996, 1, 1, 0);
        scr_guiAnimation(107, 1, 1, 0);
        scr_actionsLog("useItem", [scr_actionsLogGetName(id), other.log_text, other.name]);
    }
    
    var _effect = choose(6119, 6129, 6107, 6118, 6110, 6111, 6108);
    scr_effect_create(_effect, 25, id, id);
}

instance_destroy();
