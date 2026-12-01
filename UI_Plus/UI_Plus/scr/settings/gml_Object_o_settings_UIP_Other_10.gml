event_inherited()
with (guiParent)
{
    scr_guiContainerSpaceUpdate(rightContainer, 10, 10, 10, 10)
    scr_guiContainerChildrenSpaceUpdate(rightContainer, 0, 5)
    if (room == global.mainMenuRoom)
    {
        scr_guiCreateCombobox(rightContainer, o_combobox_UIP_second_skill_bar, (depth - 1), 0, 0, "Second action bar")
        scr_guiCreateCombobox(rightContainer, o_combobox_UIP_shieldbar, (depth - 1), 0, 0, "Block bar")
        scr_guiCreateCombobox(rightContainer, o_combobox_UIP_bookbar, (depth - 1), 0, 0, "Backfire bar")
        scr_guiCreateCombobox(rightContainer, o_combobox_UIP_colorbar, (depth - 1), 0, 0, "Bars' colors")
        scr_guiCreateCheckbox(rightContainer, o_checkbox_UIP_clock, (depth - 1), 0, 0)
        scr_guiCreateCheckbox(rightContainer, o_checkbox_UIP_craftingbutton, (depth - 1), 0, 0)
    }
    else
        scr_guiCreateText(rightContainer, (depth - 1), 0, 0, "Changing the layout of the bottom panel and the second action bar\nCan only be done from the main menu", make_colour_rgb(149, 121, 106))
    scr_guiCreateCheckbox(rightContainer, o_checkbox_UIP_hunger, (depth - 1), 0, 0)
    scr_guiCreateCheckbox(rightContainer, o_checkbox_UIP_thirst, (depth - 1), 0, 0)
    scr_guiCreateCheckbox(rightContainer, o_checkbox_UIP_indi_bleed, (depth - 1), 0, 0)
    scr_guiCreateCheckbox(rightContainer, o_checkbox_UIP_indi_stagg, (depth - 1), 0, 0)
    scr_guiCreateCheckbox(rightContainer, o_checkbox_UIP_indi_immob, (depth - 1), 0, 0)
    scr_guiCreateCheckbox(rightContainer, o_checkbox_UIP_gear_comp, (depth - 1), 0, 0)
    scr_guiCreateCheckbox(rightContainer, o_checkbox_UIP_getsome, (depth - 1), 0, 0)
    scr_guiCreateCheckbox(rightContainer, o_checkbox_UIP_ruler, (depth - 1), 0, 0)
    scr_guiCreateCheckbox(rightContainer, o_checkbox_UIP_ammocount, (depth - 1), 0, 0)
    scr_guiCreateCheckbox(rightContainer, o_checkbox_UIP_hitcount, (depth - 1), 0, 0)
    scr_guiCreateCheckbox(rightContainer, o_checkbox_UIP_triggertime, (depth - 1), 0, 0)
    var _container = scr_guiCreateContainer(rightContainer, o_guiContainerEmpty, depth)
    scr_guiSizeUpdate(_container, rightContainerWidth, 14)
    scr_guiCreateText(_container, (depth - 1), 0, 2, "Game speed (unstable)", make_colour_rgb(149, 121, 106))
    with (scr_guiCreateContainer(_container, o_music_bar, (depth - 1), 118, 2))
    {
        slider = scr_guiCreateInteractive(id, o_UIP_speedslider_gain, (depth - 1))
        with (slider)
        {
            valueMin = 0.1
            valueMax = 5
            positionPercent = (global.speedslider - 0.1) / 4.9
            event_user(1)
        }
        valueLeft = (math_round(slider.value * 10)) / 10
        valueRight = 5
        slider.valueRight = 5
    }
    _container = scr_guiCreateContainer(rightContainer, o_guiContainerEmpty, depth)
    scr_guiSizeUpdate(_container, rightContainerWidth, 14)
    scr_guiCreateText(_container, (depth - 1), 0, 2, "Toggle to game speed", make_colour_rgb(149, 121, 106))
    with (scr_guiCreateContainer(_container, o_music_bar, (depth - 1), 118, 2))
    {
        slider = scr_guiCreateInteractive(id, o_UIP_speedslider_other, (depth - 1))
        with (slider)
        {
            valueMin = 0.1
            valueMax = 5
            positionPercent = (global.speedother - 0.1) / 4.9
            event_user(1)
        }
        valueLeft = (math_round(slider.value * 10)) / 10
        valueRight = 5
        slider.valueRight = 5
    }
}
