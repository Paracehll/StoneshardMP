if (update)
{
    if (abs(global.cameraX - previousCameraX) >= cameraOffsetSizeHalf || abs(global.cameraY - previousCameraY) >= cameraOffsetSizeHalf)
    {
        borderLeft = global.cameraX - cameraOffsetSize;
        borderRight = borderLeft + global.cameraWidth + (cameraOffsetSize * 2);
        borderTop = global.cameraY - cameraOffsetSize;
        borderBottom = borderTop + global.cameraHeight + (cameraOffsetSize * 2);
        previousCameraX = global.cameraX;
        previousCameraY = global.cameraY;
        event_user(0);
    }
}
