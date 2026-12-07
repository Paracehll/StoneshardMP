if ((hasNext || scr_journalDiaryComplete()) && scr_journalDiaryTargetsComplete())
{
    with (targetsContainer)
    {
        var _i = 0;
        
        repeat (guiChildrenCount)
        {
            with (ds_list_find_value(guiChildrenList, _i))
            {
                if (image_alpha == 0)
                    instance_destroy();
                else
                    _i++;
            }
        }
    }
    
    stateEvent = 3;
}
