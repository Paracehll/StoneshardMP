function scr_caravanUpgradeOpenTrigger(arg0)
{
    var _caravanX = scr_caravanPositionGetX();
    var _caravanY = scr_caravanPositionGetY();
    
    switch (arg0)
    {
        case "Info":
            if (_caravanX != -1 && _caravanY != -1)
                scr_globalmapPaperUpdateRadius(_caravanX, _caravanY, 4, false);
            
            break;
    }
}
