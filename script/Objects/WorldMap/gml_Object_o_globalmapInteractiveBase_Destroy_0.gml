event_inherited();
highlightID = scr_globalmapHighlightDestroy(highlightID, false);
markHoverID = scr_hoverDestroy(markHoverID, false);

if (drag || edge)
    scr_guiControllerInteractiveObjectUpdate(2679, 2679);
