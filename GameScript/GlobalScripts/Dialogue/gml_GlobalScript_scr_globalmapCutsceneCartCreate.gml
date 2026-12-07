function scr_globalmapCutsceneCartCreate(arg0, arg1)
{
    with (o_globalmap)
    {
        scr_globalmapStateUpdate(-1);
        
        if (cutscene != -4)
        {
            instance_destroy(cutscene);
            cutscene = -4;
        }
        
        var _markID = -4;
        
        switch (arg0)
        {
            case 0:
            case 1:
                cutscene = scr_guiCreateSimple(id, 3186, depth - 5);
                
                with (cutscene)
                    isMoving = arg0 == 0;
                
                var _caravanGridX = scr_caravanPositionGetX();
                var _caravanGridY = scr_caravanPositionGetY();
                _markID = scr_globalmapMarkFind(6249, 16889, _caravanGridX, _caravanGridY);
                
                if (_markID == -4)
                    _markID = scr_globalmapMarkFind(6249, 8989, _caravanGridX, _caravanGridY);
                
                if (_markID != -4)
                    instance_destroy(_markID);
                
                _markID = scr_globalmapMarkCreate(858, 16889, 0, _caravanGridX, _caravanGridY, 26, 26);
                break;
            
            case 3:
            case 2:
                cutscene = scr_guiCreateSimple(id, 3249, depth - 5);
                var _playerGridX = global.playerGridX;
                var _playerGridY = global.playerGridY;
                _markID = scr_globalmapMarkFind(6249, 8989, _playerGridX, _playerGridY);
                
                if (_markID != -4)
                    instance_destroy(_markID);
                
                _markID = scr_globalmapMarkCreate(3195, 8989, 0, _playerGridX, _playerGridY, 26, 26);
                break;
        }
        
        with (_markID)
            depth = other.depth - 8;
        
        with (cutscene)
        {
            markID = _markID;
            cartPath = arg1;
            
            if (cartPath != -1)
            {
                with (cartPath)
                {
                    other.startGridX = getTileX(0);
                    other.startGridY = getTileY(0);
                    other.endGridX = getTileX(tilesCount - 1);
                    other.endGridY = getTileY(tilesCount - 1);
                    other.startAstarGridX = getPointX(0);
                    other.startAstarGridY = getPointY(0);
                    other.endAstarGridX = getPointX(pointsCount - 1);
                    other.endAstarGridY = getPointY(pointsCount - 1);
                    other.targetGridX = other.startGridX;
                    other.targetGridY = other.startGridY;
                }
            }
            
            image_xscale = other.guiVisibleAreaWidth;
            image_yscale = other.guiVisibleAreaHeight;
            scr_globalmapCutsceneCartStateUpdate(1);
        }
    }
}
