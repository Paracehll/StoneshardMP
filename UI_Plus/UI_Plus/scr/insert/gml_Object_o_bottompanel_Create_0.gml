var _bar = noone
if (global.shieldbar == 0)
{
    if (global.secondSkillBar == 0)
        scr_guiCreateSimple(id, o_UIP_skill_second_panel, (depth - 1), 174, -45)
    if (global.bookbar == 0)
    {
        scr_guiCreateContainer(id, o_UIP_bothbar_container, depth, 167, (-5 + barsOffsetY))
        scr_guiCreateInteractive(id, o_UIP_blockbar_mask, (depth - 1), 176, (-2 + barsOffsetY))
        scr_guiCreateInteractive(id, o_UIP_firebar_mask, (depth - 1), 325, (-2 + barsOffsetY))
        if (global.secondSkillBar == 1)
            scr_guiCreateSimple(id, o_UIP_skill_second_panel_P, (depth - 1), 330, -45)
    }
    else
    {
        scr_guiCreateContainer(id, o_UIP_blockbar_container, depth, 159, (-5 + barsOffsetY))
        scr_guiCreateInteractive(id, o_UIP_blockbar_mask, (depth - 1), 167, (-2 + barsOffsetY))
        if (global.secondSkillBar == 1)
            scr_guiCreateSimple(id, o_UIP_skill_second_panel_P, (depth - 1), 330, -30)
    }
}
else
{
    if (global.shieldbar == 1)
    {
        scr_guiCreateContainer(id, o_UIP_shieldbar_container, depth, 317, (4 + barsOffsetY))
        scr_guiCreateInteractive(id, o_UIP_shieldbar_mask, (depth - 1), 317, (4 + barsOffsetY))
    }
    if (global.bookbar == 0)
    {
        _bar = scr_guiCreateContainer(id, o_UIP_blockbar_container, depth, 324, (-5 + barsOffsetY))
        _bar.backfire = 1
        scr_guiCreateInteractive(id, o_UIP_firebar_mask, (depth - 1), 332, (-2 + barsOffsetY))
        if (global.secondSkillBar == 1)
            scr_guiCreateSimple(id, o_UIP_skill_second_panel_P, (depth - 1), 330, -45)
        if (global.secondSkillBar == 0)
            scr_guiCreateSimple(id, o_UIP_skill_second_panel, (depth - 1), 174, -45)
    }
    else
    {
        if (global.secondSkillBar == 1)
            scr_guiCreateSimple(id, o_UIP_skill_second_panel_P, (depth - 1), 330, -30)
        if (global.secondSkillBar == 0)
            scr_guiCreateSimple(id, o_UIP_skill_second_panel, (depth - 1), 174, -30)
    }
}
if (global.clockActive == 1)
    scr_guiCreateContainer(id, o_UIP_clock_outer, (depth - 1), 46, 3)
if (global.bookbar == 1)
{
	scr_guiCreateContainer(id, o_UIP_bookbar_container, depth, 497, (36 + barsOffsetY))
    scr_guiCreateInteractive(id, o_UIP_bookbar_mask, (depth - 1), 497, (36 + barsOffsetY))
}
if (global.UIPcrafting == 1)
{
	scr_guiCreateInteractive(id, o_gui_UIP_button_crafting, (depth - 1), 31, 40)
	scr_guiCreateSimple(id, o_UIP_button_crafting_container, (depth - 1), 0, 21)
}
