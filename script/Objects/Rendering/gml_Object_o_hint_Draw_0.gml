var _contentX = x + contentSpaceWidth;
var _contentY = y + contentSpaceHeight;
var _offsetY = 0;
draw_sprite_ext(s_point, 0, x + 5, y + 5, guiWidth - 10, guiHeight - 10, 0, bgColor, 1);
draw_sprite_ext(s_gui_context_top_line_popup, 0, x + 1, y, guiWidth - 2, 1, 0, c_white, 1);
draw_sprite_ext(s_gui_context_bot_line_popup, 0, x + 1, (y + guiHeight) - 14, guiWidth - 2, 1, 0, c_white, 1);
draw_sprite_ext(s_gui_context_mid_line_left_popup, 0, x, y + 2, 1, (guiHeight - 4) / 3, 0, c_white, 1);
draw_sprite_ext(s_gui_context_mid_line_right_popup, 0, (x + guiWidth) - 1, y + 2, 1, (guiHeight - 4) / 3, 0, c_white, 1);
draw_sprite(s_gui_context_topleft_popup, 0, x, y);
draw_sprite(s_gui_context_topmid_popup, 0, x + (guiWidth / 2), y);
draw_sprite(s_gui_context_topright_popup, 0, (x + guiWidth) - 1, y);
draw_sprite(s_gui_context_botleft_popup, 0, x, (y + guiHeight) - 14);
draw_sprite(s_gui_context_botmid_popup, 0, x + (guiWidth / 2), (y + guiHeight) - 14);
draw_sprite(s_gui_context_botright_popup, 0, (x + guiWidth) - 1, (y + guiHeight) - 14);

if (titleHeight)
{
    scr_drawTextExt(_contentX + (contentWidth / 2), _contentY, title, 16777215, contentWidth, 1, 0, global.f_digits);
    _offsetY += titleHeight;
    scr_hoversDrawLine(_contentX, _contentY + _offsetY, contentWidth, 10);
    _offsetY += lineHeight;
}

if (textTop != -4)
    _offsetY += (textTop.guiHeight + textSpace);

scr_colorTextDraw(descriptionTextMap, _contentX + (contentWidth / 2), _contentY + _offsetY, 1, 1);

if (textBottom != -4)
    _offsetY += (textBottom.guiHeight + textSpace);
