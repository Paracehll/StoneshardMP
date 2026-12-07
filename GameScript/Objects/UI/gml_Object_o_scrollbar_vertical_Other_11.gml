positionPercent = scr_convertToNewRange(position, 0, 1, 0, positionEnd);
scrolledHeight = positionPercent * scrollableHeight;
scr_guiPositionOffsetUpdate(id, guiPositionOffsetLeft, position);

with (container)
    scr_guiContainerChildrenOffsetUpdate(id, guiChildrenOffsetLeft, -other.scrolledHeight);
