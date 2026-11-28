if (screenshot != -4 && saveDirPath != "N/A" && surface_exists(screenshot))
{
    surface_save(screenshot, saveDirPath + "preview.png");
    surface_free(screenshot);
}
