function scr_cameraResolutionsCreate()
{
    global.resolutionsMap = __dsDebuggerMapCreate();
    global.resolutionsOrderList = __dsDebuggerListCreate();
    scr_cameraResolutionAdd(1280, 720, 2);
    scr_cameraResolutionAdd(1280, 800, 2);
    scr_cameraResolutionAdd(1366, 768, 2);
    scr_cameraResolutionAdd(1440, 900, 2);
    scr_cameraResolutionAdd(1600, 900, 2);
    scr_cameraResolutionAdd(1768, 992, 2);
    scr_cameraResolutionAdd(1680, 1050, 2);
    scr_cameraResolutionAdd(1920, 1080, 2);
    scr_cameraResolutionAdd(1920, 1200, 2);
    scr_cameraResolutionAdd(2560, 1080, 2);
    scr_cameraResolutionAdd(2560, 1440, 2);
}
