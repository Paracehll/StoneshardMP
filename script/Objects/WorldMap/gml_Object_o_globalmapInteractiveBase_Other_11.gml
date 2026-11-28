if (markHoverID != -4)
    markHoverID = scr_hoverDestroy(markHoverID, true);

if (markID != -4)
{
    with (markID)
    {
        if (object_index == o_globalmapMarkHover || object_is_ancestor(object_index, o_globalmapMarkHover))
            other.markHoverID = scr_hoverCreate(id, id, 9537, other.hoverPlacementsArray);
    }
}
