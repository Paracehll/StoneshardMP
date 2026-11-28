event_inherited();
depth = -12150;
scr_guiSizeUpdate(id, sprite_width, sprite_height);
scr_adaptiveMenusPositionUpdate();
skillFastPanel = instance_create_depth(-1000, -1000, depth - 5, o_skill_fast_panel);
barsOffsetY = (global.resolution == "1280x720" || global.resolution == "1280x800") * 2;
scr_guiCreateInteractive(id, 4737, depth - 1, 162, 9 + barsOffsetY);
scr_guiCreateInteractive(id, 4738, depth - 1, 325, 9 + barsOffsetY);
scr_guiCreateInteractive(id, 4723, depth - 1, 54, 42);
scr_guiCreateInteractive(id, 4734, depth - 1, 75, 42);
scr_guiCreateInteractive(id, 4731, depth - 1, 96, 42);
scr_guiCreateInteractive(id, 4724, depth - 1, 117, 42);
scr_guiCreateInteractive(id, 4727, depth - 1, 164, 27);
scr_guiCreateInteractive(id, 4728, depth - 1, 164, 48);
scr_guiCreateInteractive(id, 4725, depth - 1, 546, 42);
scr_guiCreateInteractive(id, 4730, depth - 1, 573, 42);
scr_guiCreateInteractive(id, 4733, depth - 1, 594, 42);
scr_guiCreateContainer(id, 5895, depth - 1, 0, 1000);

if (!(0 || global.playerGridX == -4))
    scr_guiCreateInteractive(id, 4735, depth - 1, 0, 0);

var _bar = -4;

if (global.shieldbar == 0)
{
    if (global.secondSkillBar == 0)
        scr_guiCreateSimple(id, 9723, depth - 1, 174, -45);
    
    if (global.bookbar == 0)
    {
        scr_guiCreateContainer(id, 9713, depth, 167, -5 + barsOffsetY);
        scr_guiCreateInteractive(id, 9717, depth - 1, 176, -2 + barsOffsetY);
        scr_guiCreateInteractive(id, 9720, depth - 1, 325, -2 + barsOffsetY);
        
        if (global.secondSkillBar == 1)
            scr_guiCreateSimple(id, 9724, depth - 1, 330, -45);
    }
    else
    {
        scr_guiCreateContainer(id, 9714, depth, 159, -5 + barsOffsetY);
        scr_guiCreateInteractive(id, 9717, depth - 1, 167, -2 + barsOffsetY);
        
        if (global.secondSkillBar == 1)
            scr_guiCreateSimple(id, 9724, depth - 1, 330, -30);
    }
}
else
{
    if (global.shieldbar == 1)
    {
        scr_guiCreateContainer(id, 9715, depth, 317, 4 + barsOffsetY);
        scr_guiCreateInteractive(id, 9718, depth - 1, 317, 4 + barsOffsetY);
    }
    
    if (global.bookbar == 0)
    {
        _bar = scr_guiCreateContainer(id, 9714, depth, 324, -5 + barsOffsetY);
        _bar.backfire = 1;
        scr_guiCreateInteractive(id, 9720, depth - 1, 332, -2 + barsOffsetY);
        
        if (global.secondSkillBar == 1)
            scr_guiCreateSimple(id, 9724, depth - 1, 330, -45);
        
        if (global.secondSkillBar == 0)
            scr_guiCreateSimple(id, 9723, depth - 1, 174, -45);
    }
    else
    {
        if (global.secondSkillBar == 1)
            scr_guiCreateSimple(id, 9724, depth - 1, 330, -30);
        
        if (global.secondSkillBar == 0)
            scr_guiCreateSimple(id, 9723, depth - 1, 174, -30);
    }
}

if (global.clockActive == 1)
    scr_guiCreateContainer(id, 9729, depth - 1, 46, 3);

if (global.bookbar == 1)
{
    scr_guiCreateContainer(id, 9716, depth, 497, 36 + barsOffsetY);
    scr_guiCreateInteractive(id, 9721, depth - 1, 497, 36 + barsOffsetY);
}

if (global.UIPcrafting == 1)
{
    scr_guiCreateInteractive(id, 9733, depth - 1, 31, 40);
    scr_guiCreateSimple(id, 9734, depth - 1, 0, 21);
}
