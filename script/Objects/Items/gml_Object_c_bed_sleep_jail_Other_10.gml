if (!instance_exists(o_player))
    exit;

var _owner = scr_glmap_getOwnerLocation();
var _owner_x = _owner.x;
var _owner_y = _owner.y;
var _faction = scr_globaltile_get("Fraction", _owner_x, _owner_y);

if (!scr_globaltile_get("playerInJailTime", _owner_x, _owner_y))
    exit;

if (!instance_exists(o_jail_confirm_panel))
{
    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 899))
    {
        owner = other.id;
        text = ds_list_find_value(global.button_hover, 105);
    }
}
else
{
    scr_smoothSaveSleep(id, sleepType, 24);
    var _currentXP = scr_atr("XP") - scr_atr("OldXP");
    
    if (_currentXP > 0)
        scr_atr_set("XP", round(scr_atr("XP") - (_currentXP * 0.015)));
}
