global.blendmodeNormal = 0;

function gpu_set_blendmode_normal(arg0)
{
    if (arg0 == global.blendmodeNormal)
        exit;
    
    var _currentBlendmode = __gpu_get_blendmode();
    global.blendmodeNormal = arg0;
    
    if (_currentBlendmode == 0 || _currentBlendmode == 100 || _currentBlendmode == 101)
        __gpu_set_blendmode(0);
}

function gpu_get_blendmode_normal()
{
    return global.blendmodeNormal;
}

function __gpu_set_blendmode(arg0)
{
    if (arg0 == 0)
        arg0 = global.blendmodeNormal;
    
    if (arg0 == 100)
        gpu_set_blendmode_ext_sepalpha(bm_src_alpha, bm_inv_src_alpha, bm_one, bm_inv_src_alpha);
    else if (arg0 == 101)
        gpu_set_blendmode_ext(bm_one, bm_inv_src_alpha);
    else if (arg0 == 102)
        gpu_set_blendmode_ext(bm_zero, bm_inv_src_alpha);
    else
        gpu_set_blendmode(arg0);
}

function __gpu_get_blendmode()
{
    var _srcColor = gpu_get_blendmode_src();
    var _dstColor = gpu_get_blendmode_dest();
    var _srcAlpha = gpu_get_blendmode_srcalpha();
    var _dstAlpha = gpu_get_blendmode_destalpha();
    
    if (_srcColor == 5 && _dstColor == 6 && _srcAlpha == 2 && _dstAlpha == 6)
        return 100;
    
    if (_srcColor == 2 && _dstColor == 6 && _srcAlpha == 2 && _dstAlpha == 6)
        return 101;
    
    if (_srcColor == 1 && _dstColor == 6 && _srcAlpha == 1 && _dstAlpha == 6)
        return 102;
    
    return gpu_get_blendmode();
}
