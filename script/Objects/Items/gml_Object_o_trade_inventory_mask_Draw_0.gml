event_inherited();

if (instance_exists(npc))
{
    var _x = x + guiParent.adaptiveOffsetX;
    var _y = y + guiParent.adaptiveOffsetY;
    
    if (avatar != -1)
        draw_sprite(avatar, 0, _x - 1, _y + 1);
    
    scr_drawText(_x + 44, _y, name, make_color_rgb(205, 195, 141), 0, 0, global.f_digits);
    scr_drawText(_x + 44, _y + 13, occupation);
    
    if (town != "N/A")
        scr_drawText(_x + 44, _y + 28, town, make_colour_rgb(149, 121, 106));
    
    if (faction != "N/A")
        scr_drawText(_x + 44, _y + 38, faction, make_colour_rgb(149, 121, 106));
    
    scr_drawText(_x + 15, _y + 57, npc.gold, 16777215);
}
