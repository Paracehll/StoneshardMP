if (backButton != -4)
{
    scr_escapeButtonListRemove(backButton);
    backButton = -4;
}

scr_guiContainerChildrenDestroy(buttonsContainer);
