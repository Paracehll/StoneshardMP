if (global.debugQuest && global.journalTab[global.journalMode] == 0)
{
    scr_hoversDrawBoard((x + addQuestContaierX) - 5, (y + addQuestContaierY) - 27, addQuestContainerWidth + 10, addQuestContainerHeight + 50);
    scr_hoversDrawBoard((x + addQuestContaierX + addQuestContainerWidth) - 10, (y + addQuestContaierY) - 27, 21, addQuestContainerHeight + 50, 1, true, 2336);
}

scr_drawBG(x, y, sprite_width, sprite_height, make_color_rgb(27, 25, 38));
