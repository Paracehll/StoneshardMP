event_inherited();
surfacePremultAlpha = true;
seaImageNumber = 34;
seaTilesNumber = 16;
seaImageIndex = irandom_range(0, seaImageNumber - 1);
seaImageSpeed = 0.19;
uSaturationAmount = shader_get_uniform(shd_saturation, "uAmount");
scr_guiPositionPrecisionUpdate(id, 10);
