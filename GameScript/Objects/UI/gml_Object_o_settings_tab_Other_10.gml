with (guiParent)
{
    with (rightContainer)
    {
        scr_guiContainerChildrenDestroy(id);
        scr_guiContainerSpaceUpdate(id, 0, 0, 0, 0);
        scr_guiContainerChildrenSpaceUpdate(id, 0, 0);
    }
    
    with (scrollbar)
        reset = true;
}

with (o_settings_tab)
{
    image_index = 0;
    is_activate = true;
}

is_activate = false;
image_index = 2;
global.settingsMenuTab = object_index;

if (asset_get_index("o_msl_menu_mod") >= 0 && object_index == asset_get_index("o_msl_menu_mod"))
{
    with (guiParent)
    {
        scr_guiContainerSpaceUpdate(rightContainer, 5, 5, 5, 5);
        scr_guiContainerChildrenSpaceUpdate(rightContainer, 0, 2);
        var _w = rightContainerWidth - 10;
        var _msNameArr = ["", "Ручное сохранение", "Manual Save", "手动保存", "Manuelles Speichern", "Guardado manual", "Sauvegarde manuelle", "Salvataggio manuale", "Salvamento manual", "Ręczny zapis", "Manuel Kaydetme", "手動セーブ", "수동 저장"];
        
        with (scr_guiCreateSimple(rightContainer, 1397, depth - 1))
        {
            text = _msNameArr[clamp(global.language, 1, 12)];
            image_xscale = _w;
            image_yscale = 16;
            scr_guiSizeUpdate(id, image_xscale, image_yscale);
        }
        
        var _msLblArr = ["", "Сохранить", "Save", "保存", "Speichern", "Guardar", "Sauvegarder", "Salva", "Salvar", "Zapisz", "Kaydet", "セーブ", "저장"];
        var _msRow = scr_guiCreateContainer(rightContainer, 85, depth);
        scr_guiSizeUpdate(_msRow, _w, 20);
        scr_guiCreateText(_msRow, depth - 1, 0, 4, _msLblArr[clamp(global.language, 1, 12)], make_colour_rgb(149, 121, 106));
        
        with (scr_guiCreateSimple(_msRow, 9678, depth - 1, 111, 0))
            scr_guiSizeUpdate(id, sprite_width, sprite_height);
        
        with (scr_guiCreateSimple(_msRow, 9678, depth - 1, 208, 0))
        {
            is_secondary = true;
            scr_guiSizeUpdate(id, sprite_width, sprite_height);
        }
    }
}
