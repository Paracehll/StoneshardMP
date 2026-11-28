contentWidth = guiParent.contentWidth;
maxTextWidth = contentWidth - iconWidth - iconSpace;
text = scr_stringInsertLineBreaks(text, maxTextWidth);
textWidth = scr_stringGetWidthExt(text, maxTextWidth);
scr_guiSizeUpdate(id, iconWidth + iconSpace + textWidth, max(iconHeight, scr_stringGetHeightExt(text, maxTextWidth)));
