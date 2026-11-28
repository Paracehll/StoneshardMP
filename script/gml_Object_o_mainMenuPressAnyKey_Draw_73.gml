var _alpha = (sin(current_time / 500) + 1) / 2;
scr_drawText(global.cameraX + (global.cameraWidth / 2), (global.cameraY + global.cameraHeight) - 50, text, 16777215, 1, 0, global.f_digits, 0.5, _alpha);
