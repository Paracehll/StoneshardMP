positionPercent = scr_convertToNewRange(position, 0, 1, 0, positionEnd);
scrolledWidth = positionPercent * scrollableWidth;
scr_guiPositionOffsetUpdate(id, position, guiPositionOffsetTop);

with (container)
    scr_guiContainerChildrenOffsetUpdate(id, -other.scrolledWidth, guiChildrenOffsetTop);
