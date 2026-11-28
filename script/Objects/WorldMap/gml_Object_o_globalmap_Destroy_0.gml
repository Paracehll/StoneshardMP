__dsDebuggerListClear(global.globalmapUserMarksList);

with (marksContainer)
{
    for (var _i = 0; _i < guiChildrenCount; _i++)
    {
        with (ds_list_find_value(guiChildrenList, _i))
        {
            if (object_index == o_globalmapMarkUser)
                ds_list_add(global.globalmapUserMarksList, sprite_get_name(sprite_index), image_index, guiLayoutOffsetLeft / global.glmapScale, guiLayoutOffsetTop / global.glmapScale);
        }
    }
}

event_inherited();
scr_escapeButtonListRemove();

with (o_gui_button_map)
    actionKeyNoCheck = false;

instance_destroy(blockGUI);
instance_destroy(o_globalmapMarksUserContext);
