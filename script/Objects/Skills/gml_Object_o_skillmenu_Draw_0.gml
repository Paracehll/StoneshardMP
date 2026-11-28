scr_drawBG(x + leftContainerX, y + leftContainerY, leftContainerWidth, leftContainerHeight, make_color_rgb(27, 25, 38));
scr_drawBG(x + rightContainerX, y + rightContainerY, rightContainerWidth, rightContainerHeight, make_color_rgb(27, 25, 38));
draw_sprite(branchSprite, 0, rightContainer.x, rightContainer.y);
scr_drawText(rightContainer.x + (rightContainerWidth / 2), rightContainer.y, branchName, 16777215, 1, 0, global.f_digits);
