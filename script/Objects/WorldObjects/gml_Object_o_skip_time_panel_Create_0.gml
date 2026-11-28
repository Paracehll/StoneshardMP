event_inherited();
drawText = false;
bgSprite = 6955;
owner = -4;
sleepType = -4;
sliderBar = scr_guiCreateContainer(id, 5804, depth - 1, contentAreaX + 10, contentAreaY + 74);
slider = scr_guiCreateInteractive(sliderBar, 5806, depth - 2);

with (sliderBar)
    sleepScale = min(23, math_round(scr_atr("Sleep_Scale") + (scr_atr("Fatigue") / 5)));

scr_guiLayoutOffsetUpdate(acceptButton, 155, 145);
scr_guiLayoutOffsetUpdate(cancelButton, 257, 145);
