if (x < (global.cameraX - 50) || x > (global.cameraX + global.cameraWidth + 50) || y < (global.cameraY - 50) || y > (global.cameraY + global.cameraHeight + 50))
    instance_destroy();
