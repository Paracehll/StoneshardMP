event_inherited();
var _change = 5 - (0.05 * scr_atr("Sanity"));
save_counter = clamp(save_counter + _change, 0, 100);
stage = clamp(stage + _change, 0, 100);
