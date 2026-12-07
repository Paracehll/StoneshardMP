function scr_screenPositionCenter(arg0 = 0, arg1 = 0)
{
    x = math_round(global.cameraX + (global.cameraWidth / 2) + arg0);
    y = math_round(global.cameraY + (global.cameraHeight / 2) + arg1);
}
