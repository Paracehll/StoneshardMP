function scr_loadingCreate(arg0 = -4, arg1 = "N/A", arg2 = -1)
{
    var _imageIndex = 0;
    
    if (instance_exists(o_loading))
    {
        with (o_loading)
            _imageIndex = image_index;
        
        instance_destroy(o_loading);
    }
    
    var _loading = scr_guiCreateSimple(global.guiBaseContainerVisible, 4672, 0, global.cameraWidth - 10, global.cameraHeight - 10);
    
    with (_loading)
    {
        ownerObject = arg0;
        
        if (ownerObject != -4)
            image_alpha = 0;
        
        text = arg1;
        image_index = _imageIndex;
        alarm[0] = arg2;
    }
    
    return _loading;
}
