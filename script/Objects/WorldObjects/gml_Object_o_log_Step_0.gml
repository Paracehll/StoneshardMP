diss /= 1.1;
var num = instance_number(o_log) - startNum;
y = (global.cameraY + global.cameraHeight) - 100 - (20 * num);
x = global.cameraX + 15;
image_alpha /= 1.005;

if (image_alpha <= 0.01)
    instance_destroy();
