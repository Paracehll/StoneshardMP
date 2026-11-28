contentWidth = (drawAreaWidth - (contentSpaceX * 2)) * surfaceScale;
textWidth = contentWidth - ((borderSpaceSize + textSpaceWidth + 2) * 2);
classDescription = scr_stringInsertLineBreaks(classDescription, textWidth, global.f_dmg, textScale);
raceDescription = scr_stringInsertLineBreaks(raceDescription, textWidth, global.f_dmg, textScale);
classDescriptionHeight = scr_characterBioTextGetHeight(headerHeight, classDescription, textWidth, borderSpaceSize, surfaceScale);
raceDescriptionHeight = scr_characterBioTextGetHeight(headerHeight, raceDescription, textWidth, borderSpaceSize, surfaceScale);
contentHeight = classDescriptionHeight + raceDescriptionHeight + spaceHeight;
