function scr_sleep_scale_change(arg0)
{
    var _sleep_scale = clamp(scr_atr("Sleep_Scale") + arg0, 0, 23);
    scr_atr_set_simple("Sleep_Scale", _sleep_scale);
}
