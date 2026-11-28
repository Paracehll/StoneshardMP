event_inherited();
var _cardX = (guiParent.x + guiParent.rightContainerX) - 1;
var _cardY = (guiParent.y + guiParent.adaptiveOffsetY) - 1;

with (selectedCard)
    scr_drawCharCard(_cardX, _cardY, 6803, avatarSprite, name, class, textAreaWidth, textAreaHeight, textAreaSpace, false);
