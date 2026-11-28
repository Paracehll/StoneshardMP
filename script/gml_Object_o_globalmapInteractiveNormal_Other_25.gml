event_inherited();

switch (guiInteractiveState)
{
    case 5:
        if (!drag && !edge && !global.contract_test)
        {
            if (markID != -4)
            {
                if (markID.object_index == o_globalmapMarkUser)
                {
                    audio_play_sound(snd_checkbox_off, 4, 0);
                    instance_destroy(markID);
                    markID = -4;
                    event_user(1);
                }
            }
            else
            {
                var _highlightAnimatePrevious = highlightAnimate;
                highlightAnimate = false;
                scr_guiInteractiveEventPerform(id, 1);
                highlightAnimate = _highlightAnimatePrevious;
                
                with (guiParent)
                {
                    with (scr_guiCreateContainer(global.guiBaseContainerVisible, 2815, -12900, 0, 0, 1))
                    {
                        var _borderSize = 10;
                        scr_guiLayoutOffsetUpdate(id, clamp(scr_guiScreenX(global.guiMouseX) - 10, _borderSize, global.cameraWidth - guiWidth - _borderSize), clamp(scr_guiScreenY(global.guiMouseY) - 10, _borderSize, global.cameraHeight - guiHeight - _borderSize));
                    }
                    
                    global.glmapUserMarkX = ((mapOffsetX + global.guiMouseX) - x) / global.glmapScale;
                    global.glmapUserMarkY = ((mapOffsetY + global.guiMouseY) - y) / global.glmapScale;
                }
            }
        }
        
        break;
}
