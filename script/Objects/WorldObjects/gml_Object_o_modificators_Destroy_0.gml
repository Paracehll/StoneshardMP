if (destroy_anim && guiVisible)
{
    with (instance_create_depth(x, y, 0, o_BuffEffectDestroyer))
        sprite_index = other.sprite_index;
}

if (actionsLogDrop)
{
    if (instance_exists(target) && scr_actionsLogVisible(target) && target.HP > 0)
        scr_actionsLog("dropEffect", [scr_actionsLogGetName(target), scr_actionsLogGetName(id)]);
}

hoverID = scr_hoverDestroy(hoverID, false);
event_inherited();
