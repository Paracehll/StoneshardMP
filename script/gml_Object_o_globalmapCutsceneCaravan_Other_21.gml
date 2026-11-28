event_inherited();

if (trackAstarGridX != -1 && trackAstarGridY != -1)
{
    if (trackAstarGridX == targetAstarGridX && trackAstarGridY == targetAstarGridY)
    {
        var _nextGridX = nextGridX;
        var _nextGridY = nextGridY;
        
        if (_nextGridX == endGridX && _nextGridY == endGridY)
        {
            if (!scr_caravanMovementTileHasParking(_nextGridX, _nextGridY))
            {
                var _parkingTileArray = scr_caravanMovementTileFindParking(_nextGridX, _nextGridY, trackAstarGridX, trackAstarGridY);
                endGridX = _parkingTileArray[0];
                endGridY = _parkingTileArray[1];
                endAstarGridX = (endGridX * 3) + 1;
                endAstarGridY = (endGridY * 3) + 1;
            }
        }
        
        if (!cartPath.generateFromGrid(global.astarCaravanGrid, trackAstarGridX, trackAstarGridY, endAstarGridX, endAstarGridY))
        {
            alarm[0] = room_speed / 2;
            audio_sound_gain(soundRoad, 0, 200);
            audio_sound_gain(soundField, 0, 200);
            audio_sound_gain(soundForest, 0, 200);
            audio_play_sound(snd_caravan_short_stop, 4, false);
        }
        
        trackAstarGridX = -1;
        trackAstarGridY = -1;
    }
}
