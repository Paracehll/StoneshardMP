surface_set_reset_camera(false);
scr_unitsRenderSurfacesValidate();
var _surfaceRead = surfaceRead;
var _surfaceWrite = surfaceWrite;
var _basePaddingSize = 80 * global.cameraScale;

for (var _i = 0; _i < objectsArrayLength; _i++)
{
    with (objectsArray[_i])
    {
        if (isVisible && onUnitEffectsExist)
        {
            scr_unitRenderCalculateOrigin(id);
            var _surfaceDataArray = scr_atlasRenderSurfaceReserve(surfaceSize, _basePaddingSize);
            surfaceIndex = _surfaceDataArray[0];
            surfaceOffsetX = _surfaceDataArray[1];
            surfaceOffsetY = _surfaceDataArray[2];
            scr_unitRenderRedraw(id, _surfaceRead, _surfaceWrite, scr_atlasRenderSurfaceGet(surfaceIndex));
        }
        else
        {
            surfaceIndex = -1;
        }
    }
}

surface_set_reset_camera(true);
