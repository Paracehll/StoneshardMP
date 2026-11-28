event_inherited();

with (guiParent)
{
    if (drawLeftTrackVertical)
        draw_sprite(s_journal_scrollbar_track, 0, (x + leftContainerX + leftContainerWidth) - 14, (y + leftContainerY) - 1);
    
    if (drawRightTrackVertical)
        draw_sprite(s_journal_scrollbar_track, 0, (x + rightContainerX + rightContainerWidth) - 14, (y + rightContainerY) - 1);
    
    if (drawRightTrackHorizontal)
        draw_sprite(s_journal_scrollbar_track_horizontal, 0, (x + rightContainerX) - 1, (y + rightContainerY + rightContainerHeight) - 14);
}
