var _diss = min(200, diss);
var _alpha = (_diss * _diss) / 45000;

if (_alpha > 0)
{
    var _blendmodeNormalPrevious = gpu_get_blendmode_normal();
    gpu_set_blendmode_normal(101);
    __gpu_set_blendmode(1);
    scr_drawSurfaceSolid(surface, 0, 0, 0, 1, 1, 0, color_premultalpha(255, _alpha), _alpha, 1);
    scr_drawSurfaceSolid(surface, 0, 0, 0, 1, 1, 0, color_premultalpha(16777215, _alpha), _alpha, 1);
    __gpu_set_blendmode(0);
    gpu_set_blendmode_normal(_blendmodeNormalPrevious);
}
