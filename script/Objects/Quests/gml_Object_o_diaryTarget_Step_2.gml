if (!ds_exists(map, ds_type_map))
{
    show_message("[!] DIARY TARGET ERROR [!]\n\nMap doesn't exist.\n\nLast data:\nquest: " + string(quest) + "\n" + "text: " + string(text) + "\n" + "progress: " + string(progress) + "\n" + "progressMax: " + string(progressMax) + "\n\n" + "Make a screenshot and report your recent actions on Discord or Steam, thank you!");
    
    with (o_diary)
        event_user(1);
    
    exit;
}

if (!ds_exists(structure, ds_type_list))
{
    show_message("[!] DIARY TARGET ERROR [!]\n\nList doesn't exist.\n\nLast data:\nquest: " + string(quest) + "\n" + "text: " + string(text) + "\n" + "progress: " + string(progress) + "\n" + "progressMax: " + string(progressMax) + "\n\n" + "Make a screenshot and report your recent actions on Discord or Steam, thank you!");
    
    with (o_diary)
        event_user(1);
    
    exit;
}

if (!visible)
    exit;

var _targetData = -4;

if (quest)
    _targetData = scr_journalGetTarget(number, structure, quest, 0, map);
else
    _targetData = scr_journalGetTarget(number, structure, quest, shift, map);

text = _targetData[0];
progress = _targetData[1];
progressMax = _targetData[2];
var _targetShow = quest ? progress : _targetData[3];

if (_targetShow >= 0)
{
    if (active)
    {
        if (effectDestroy)
        {
            if (image_alpha == 0)
            {
                if (guiHeight == 0)
                    instance_destroy();
                else
                    scr_guiSizeUpdate(id, guiWidth, lerp_ext(guiHeight, 0, 0.2, 0.5));
            }
            else
            {
                image_alpha = scr_approach(image_alpha, 0, 0.05);
            }
        }
        else
        {
            if (image_alpha == 1 && progress >= progressMax && !effectStarted)
            {
                var _otherEffectStarted = false;
                
                with (o_diaryTarget)
                {
                    if (effectStarted)
                    {
                        _otherEffectStarted = true;
                        break;
                    }
                }
                
                if (!_otherEffectStarted)
                {
                    effectStarted = true;
                    effectFinished = false;
                }
            }
            
            image_alpha = scr_approach(image_alpha, 1, 0.05);
        }
    }
    else if (alarm[0] == -1)
    {
        alarm[0] = effectImageNumber / effectImageSpeed;
    }
}
