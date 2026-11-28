is_permanent = false;
yy = 0;
target = 5376;
image_speed = 0.5;
light = scr_light_constructor(x, y, 0, 5290);
animationDestroy = false;

with (light)
    blend = make_color_rgb(246, 165, 80);

targetVisible = true;
anchorTargetShifts = __dsDebuggerMapCreate();
