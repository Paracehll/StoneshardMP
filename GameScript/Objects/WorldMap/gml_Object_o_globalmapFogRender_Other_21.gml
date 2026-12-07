if (global.fog)
{
    var _tiledOffsetX = (-startGridX * 52) + 52;
    var _tiledOffsetY = (-startGridY * 52) + 52;
    var _startGridX = max(0, startGridX - 1);
    var _startGridY = max(0, startGridY - 1);
    var _endGridX = min(global.worldWidth, endGridX + 1);
    var _endGridY = min(global.worldHeight, endGridY + 1);
    var _offsetX = -startGridX * 52;
    var _offsetY = -startGridY * 52;
    var _isPaperInBounds = scr_globalmapPaperIsInBounds(_startGridX, _endGridX, _startGridY, _endGridY);
    
    if (__is_undefined(scr_globalmapCacheGet(key)))
    {
        var _surface = surface_create(surfaceWidth, surfaceHeight);
        surface_set_target(_surface);
        draw_clear_alpha(c_black, 0);
        gpu_set_blendmode_normal(100);
        draw_sprite_tiled_ext(s_glmap_fog_papertile, 0, _tiledOffsetX, _tiledOffsetY, surfaceScale, surfaceScale, c_white, 1);
        scr_globalmapBatchDrawGrid(global.glmapBatchGridBorders, _startGridX, _startGridY, _endGridX, _endGridY, 16777215, surfaceScale, _offsetX, _offsetY);
        __gpu_set_blendmode(102);
        scr_globalmapFogDraw(14717, _startGridX, _startGridY, _endGridX, _endGridY, surfaceScale, _offsetX, _offsetY);
        __gpu_set_blendmode(0);
        scr_globalmapFogDraw(12349, _startGridX, _startGridY, _endGridX, _endGridY, surfaceScale, _offsetX, _offsetY);
        gpu_set_blendmode_normal(0);
        __surface_reset_target();
        scr_globalmapCacheAdd(key, _surface, _startGridX, _startGridY, _endGridX, _endGridY);
    }
    
    if (_isPaperInBounds && __is_undefined(scr_globalmapCacheGet(keyPaper)))
    {
        var _surface = surface_create(surfaceWidth, surfaceHeight);
        surface_set_target(_surface);
        draw_clear_alpha(c_black, 0);
        gpu_set_blendmode_normal(100);
        scr_globalmapBatchDrawArray(global.glmapBatchArrayPaperGround, _startGridX, _startGridY, _endGridX, _endGridY, 16777215, surfaceScale, _offsetX, _offsetY);
        scr_globalmapBatchDrawGrid(global.glmapBatchGridPaperSea, _startGridX, _startGridY, _endGridX, _endGridY, 16777215, surfaceScale, _offsetX, _offsetY);
        scr_globalmapBatchDrawGrid(global.glmapBatchGridPaperWater, _startGridX, _startGridY, _endGridX, _endGridY, 16777215, surfaceScale, _offsetX, _offsetY);
        scr_globalmapBatchDrawGrid(global.glmapBatchGridPaperRoad, _startGridX, _startGridY, _endGridX, _endGridY, 16777215, surfaceScale, _offsetX, _offsetY);
        scr_globalmapBatchDrawArray(global.glmapBatchArrayPaperMountBottom, _startGridX, _startGridY, _endGridX, _endGridY, 16777215, surfaceScale, _offsetX, _offsetY);
        scr_globalmapBatchDrawGrid(global.glmapBatchGridPaperTree, _startGridX, _startGridY, _endGridX, _endGridY, 16777215, surfaceScale, _offsetX, _offsetY);
        scr_globalmapBatchDrawGrid(global.glmapBatchGridPaperEncounter, _startGridX, _startGridY, _endGridX, _endGridY, 16777215, surfaceScale, _offsetX, _offsetY);
        scr_globalmapBatchDrawGrid(global.glmapBatchGridPaperSingleTree, _startGridX, _startGridY, _endGridX, _endGridY, 16777215, surfaceScale, _offsetX, _offsetY);
        scr_globalmapBatchDrawArray(global.glmapBatchArrayPaperMountTop, _startGridX, _startGridY, _endGridX, _endGridY, 16777215, surfaceScale, _offsetX, _offsetY);
        __gpu_set_blendmode(102);
        scr_globalmapBatchDrawGrid(global.glmapBatchGridBorders, _startGridX, _startGridY, _endGridX, _endGridY, 16777215, surfaceScale, _offsetX, _offsetY);
        __gpu_set_blendmode(0);
        gpu_set_blendmode_normal(0);
        __surface_reset_target();
        scr_globalmapCacheAdd(keyPaper, _surface, _startGridX, _startGridY, _endGridX, _endGridY);
    }
    
    if (_isPaperInBounds && __is_undefined(scr_globalmapCacheGet(keyPaperMask)))
    {
        var _surface = surface_create(surfaceWidth, surfaceHeight);
        surface_set_target(_surface);
        draw_clear_alpha(c_black, 1);
        gpu_set_blendmode_normal(100);
        gpu_set_colorwriteenable(true, false, false, false);
        
        for (var _i = _startGridX; _i < _endGridX; _i++)
        {
            for (var _j = _startGridY; _j < _endGridY; _j++)
            {
                var _tileIndex = ds_grid_get(global.globalmapPaperTilesGrid, _i, _j);
                
                if (_tileIndex != 0)
                    draw_sprite_ext(s_glmap_paper_strip2, _tileIndex, (_i * 52) + _offsetX, (_j * 52) + _offsetY, surfaceScale, surfaceScale, 0, c_white, 1);
            }
        }
        
        if (paperTilesNewArray != -1)
        {
            gpu_set_colorwriteenable(false, true, false, false);
            var _paperTilesNewArrayLength = array_length(paperTilesNewArray);
            
            for (var _i = 0; _i < _paperTilesNewArrayLength; _i += 2)
            {
                var _gridX = paperTilesNewArray[_i];
                var _gridY = paperTilesNewArray[_i + 1];
                var _tileIndex = ds_grid_get(global.globalmapPaperTilesGrid, _gridX, _gridY);
                
                if (_tileIndex != 0)
                    draw_sprite_ext(s_glmap_paper_strip2, _tileIndex, (_gridX * 52) + _offsetX, (_gridY * 52) + _offsetY, surfaceScale, surfaceScale, 0, c_white, 1);
            }
            
            paperTilesNewArray = -1;
        }
        
        gpu_set_colorwriteenable(false, false, true, false);
        draw_sprite_tiled(s_mainMenuSmokeNoise, 0, noiseOffsetX, noiseOffsetY);
        gpu_set_colorwriteenable(true, true, true, true);
        gpu_set_blendmode_normal(0);
        __surface_reset_target();
        scr_globalmapCacheAdd(keyPaperMask, _surface, _startGridX, _startGridY, _endGridX, _endGridY);
    }
    
    gpu_set_blendmode_normal(101);
    scr_globalmapCacheDraw(key, 0, 0, surfaceScale, surfaceScale, 16777215, 1);
    
    if (_isPaperInBounds)
    {
        shader_set(shd_globalmap_paper);
        texture_set_stage(uDestTexture, scr_globalmapCacheGetTexture(key));
        texture_set_stage(uMaskTexture, scr_globalmapCacheGetTexture(keyPaperMask));
        shader_set_uniform_f(uThreshold, paperThreshold);
        scr_globalmapCacheDraw(keyPaper, 0, 0, surfaceScale, surfaceScale, 16777215, 1);
        shader_reset();
    }
    
    gpu_set_blendmode_normal(0);
}
