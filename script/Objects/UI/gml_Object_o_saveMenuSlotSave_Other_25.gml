var _previewPath = scr_slotSaveGetPath(slotDirName, saveDirName) + "preview.png";

if (file_exists(_previewPath))
    previewSprite = sprite_add(_previewPath, 0, false, false, 0, 0);

loadButton = scr_guiCreateInteractive(id, 4746, depth - 1, 349, 18);
deleteButton = scr_guiCreateInteractive(id, 4747, depth - 1, 349, 46);
var _valid = valid;
var _wipeVersionValid = wipeVersion == global.slotsWipeVersion;
var _compilerValid = compiler == global.slotsCompiler;

with (loadButton)
{
    if (!_valid)
    {
        is_activate = false;
        is_deactivate = true;
        simpleHoverText = ds_list_find_value(global.button_hover, 99);
    }
    else if (!_wipeVersionValid)
    {
        is_activate = false;
        is_deactivate = true;
        simpleHoverText = string_replace(ds_list_find_value(global.button_hover, 88), "/*VERSION_NUMBER*/", scr_slotsGetWipeVersionString(other.wipeVersion));
    }
    else if (!_compilerValid)
    {
        is_activate = false;
        is_deactivate = true;
        simpleHoverText = string_replace(ds_list_find_value(global.button_hover, 135), "/*COMPILER_NAME*/", other.compiler);
    }
}

scr_guiSizeUpdate(id, sprite_width, sprite_height);
