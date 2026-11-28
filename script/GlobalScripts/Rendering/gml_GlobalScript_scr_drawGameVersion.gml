function scr_drawGameVersion(arg0, arg1, arg2 = 0)
{
    static _wasPointed = false;
    
    var _versionString = "Beta " + string("0.9.4.25");
    var _versionColor = 16777215;
    scr_drawText(arg0, arg1 + arg2, _versionString, _versionColor, 1, 1, global.f_dmg, 0.5, image_alpha);
}
