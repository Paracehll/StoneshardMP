var _gainNext = scr_approach(gain, 100 * (window_has_focus() || !global.gain_mute_background), 20);

if (gain != _gainNext)
{
    gain = _gainNext;
    audio_master_gain(global.gain * (gain / 100));
}
