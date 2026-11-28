with (o_time_controller)
{
    if (global.fog)
        scr_console_FOG_visible([""]);
    
    if (global.UI_is_on)
        scr_console_UI_visible([""]);
}

blockGUI = scr_guiCreateSimple(global.guiBaseContainerHidden, 6850, -12500);

with (o_inventory)
    event_user(2);

with (o_skillmenu)
    event_user(2);

with (o_character_panel)
    event_user(2);

unit = -4;
unitSpritesArray = texturegroup_get_sprites("Units");
unitSpritesArrayLength = array_length(unitSpritesArray);
unitSpritesArrayIndex = -1;
copyTemplate = "";
copyTemplate += "#region Смещение состояния текста и индикатора над головой\r\n\r\n";
copyTemplate += "indicatorOffset = [/*INDICATOR_ARRAY*/];\r\n";
copyTemplate += "textOffset = [/*TEXT_ARRAY*/];\r\n\r\n";
copyTemplate += "#endregion";
help = "";
help += "Переключение спрайтов - стрелки влево-вправо\n";
help += "Смена отступа у индикаторов - зажатие I + стрелки\n";
help += "Смена отступа у текста - зажатие T + стрелки\n";
help += "Копирование настроек - C";
