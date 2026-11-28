if (!is_activate)
    exit;

var _dialog_id = dialog_id;

if (scr_getAgredMobsCount(true, true))
    exit;

var _dialogue_inst = -4;
var _need_vision = is_ignore_non_visible;

with (owner)
{
    if (state != "KO" && state != "transition")
    {
        if (_need_vision && !is_visible())
            exit;
        
        _dialogue_inst = scr_dialogue_start(_dialog_id);
    }
}

if (instance_exists(_dialogue_inst))
{
    if (destroy)
        instance_destroy();
    
    if (delete_owner)
        owner = -4;
}
