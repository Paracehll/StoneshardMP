event_inherited();
var _markWidth = 20;
var _markHeight = 20;
var _marksArray = [10397, 9693, 13340, 6156, 3611, 16844, 15365, 3033, 1664, 2212, 15040, 8081];
var _marksArrayLength = array_length(_marksArray);

for (var _i = 0; _i < _marksArrayLength; _i++)
{
    with (scr_guiCreateInteractive(id, 1006, depth - 1))
    {
        markSpriteIndex = _marksArray[_i];
        markImageIndex = 0;
        alarm[0] = 4;
        image_xscale = _markWidth;
        image_yscale = _markHeight;
        scr_guiSizeUpdate(id, image_xscale, image_yscale);
    }
}

scr_guiContainerSpaceUpdate(id, 9, 10, 9, 10);
scr_guiContainerSizeMaxUpdate(id, _markWidth * 4);
scr_guiContainerLayoutUpdate(id);
alarm[0] = 5;
image_xscale = guiWidth;
image_yscale = guiHeight;
scr_guiCreateInteractive(id, 926, depth);
blockGUI = scr_guiCreateSimple(global.guiBaseContainerVisible, 6850, depth + 1);
height = 26;
scr_escapeButtonListAdd();
audio_play_sound(snd_gui_context_menu, 3, 0);
