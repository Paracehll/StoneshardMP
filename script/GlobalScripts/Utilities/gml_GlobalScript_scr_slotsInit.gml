function scr_slotsInit()
{
    global.slotsWipeVersionInit = scr_slotsGetWipeVersion("0.7.0.0");
    global.slotsWipeVersion = scr_slotsGetWipeVersion();
    global.slotsCompilerInit = "VM";
    global.slotsCompiler = code_is_compiled() ? "YYC" : "VM";
    global.slotLoaded = false;
    global.slotsMap = scr_slotsMapLoad();
}
