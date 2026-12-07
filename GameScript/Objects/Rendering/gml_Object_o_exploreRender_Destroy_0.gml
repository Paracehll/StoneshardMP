with (buffsContainer)
{
    repeat (guiChildrenCount)
    {
        var _buff = ds_list_find_value(guiChildrenList, 0);
        
        with (_buff)
        {
            x = -15000;
            y = -15000;
            guiVisibility = false;
            scr_guiVisibleUpdate(id, false);
            scr_guiContainerChildRemove(other.id, id);
            scr_guiInteractiveEventUpdate(id, -4);
        }
    }
}

with (skillsContainer)
{
    repeat (guiChildrenCount)
    {
        var _skill = ds_list_find_value(guiChildrenList, 0);
        
        with (_skill)
        {
            if (object_is_ancestor(object_index, o_skill_passive))
            {
                x = -15000;
                y = -15000;
                guiVisibility = false;
                scr_guiVisibleUpdate(id, false);
                scr_guiContainerChildRemove(other.id, id);
                scr_guiInteractiveEventUpdate(id, -4);
            }
            else
            {
                instance_destroy();
            }
        }
    }
}

event_inherited();
