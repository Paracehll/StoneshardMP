depth = -11125;
var _resolutionDataArray = scr_cameraResolutionGet();
gameWidth = _resolutionDataArray[0];
gameHeight = _resolutionDataArray[1];
gameScale = _resolutionDataArray[2];
surface = -4;
uAmount = shader_get_uniform(shd_brightness, "uAmount");
uTexel = shader_get_uniform(shd_brightness, "uTexel");
