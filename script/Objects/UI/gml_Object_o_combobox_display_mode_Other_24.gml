event_inherited();

if (os_type == os_windows)
{
    ds_list_add(optionsNamesList, scr_cameraDisplayModeName("windowed"), scr_cameraDisplayModeName("borderless"), scr_cameraDisplayModeName("fullscreenBorderless"), scr_cameraDisplayModeName("fullscreenExclusive"));
    ds_list_add(optionsValuesList, "windowed", "borderless", "fullscreenBorderless", "fullscreenExclusive");
}
else
{
    ds_list_add(optionsNamesList, scr_cameraDisplayModeName("windowed"), scr_cameraDisplayModeName("fullscreenExclusive"));
    ds_list_add(optionsValuesList, "windowed", "fullscreenExclusive");
}

optionIndex = ds_list_find_index(optionsValuesList, global.displayMode);

if (optionIndex == -1)
{
    optionIndex = 0;
    global.displayMode = ds_list_find_value(optionsValuesList, 0);
}
