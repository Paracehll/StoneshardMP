event_inherited();
title = scr_stringInsertLineBreaks(ds_list_find_value(global.rep_other, 3), minWidth, global.f_digits, textScale);
titleHeight = scr_stringGetHeightExt(title, minWidth, global.f_digits, textScale);
sourcesHeight = (((ds_list_size(global.rep_sources_pos) + ds_list_size(global.rep_sources_neg)) - 2) * fontDmgHeight) + spaceHeight;
contentWidth = minWidth;
contentHeight = titleHeight + lineHeight + sourcesHeight;
