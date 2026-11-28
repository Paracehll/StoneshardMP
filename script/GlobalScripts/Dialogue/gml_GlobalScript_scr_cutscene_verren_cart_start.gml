function scr_cutscene_verren_cart_start()
{
    var _cartPath = new ctr_CartPathVerren();
    var _brynnStablesData = scr_glmap_getLocation("BrynnSuburbs");
    var _startAstarGridX = (global.playerGridX * 3) + 1;
    var _startAstarGridY = (global.playerGridY * 3) + 1;
    var _endAstarGridX = (_brynnStablesData.x * 3) + 1;
    var _endAstarGridY = (_brynnStablesData.y * 3) + 1;
    _cartPath.generateFromGrid(global.astarCartGrid, _startAstarGridX, _startAstarGridY, _endAstarGridX, _endAstarGridY);
    scr_globalmapCreate(-1);
    scr_globalmapCutsceneCartCreate(3, _cartPath);
}
