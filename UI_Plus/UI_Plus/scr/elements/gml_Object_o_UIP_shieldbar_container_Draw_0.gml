draw_self()
var _colorchange = (global.colorbar * 2)
with (o_player)
{
    if (sec_block > Block_Power)
        sec_block = lerp(sec_block, Block_Power, 0.2)
    else if (sec_block < Block_Power)
        sec_block = Block_Power
    if (sec_block2 < Block_Power)
        sec_block2 = lerp(sec_block2, Block_Power, 0.2)
    else
        sec_block2 = Block_Power
    var _shieldBarWidth = sprite_get_width(s_UIP_shieldbar)
    var _shieldBarHight = sprite_get_height(s_UIP_shieldbar)
    var _shieldHight = (Block_PowerMax == 0 ? _shieldBarHight : math_round(((sec_block * _shieldBarHight) / Block_PowerMax)))
    var _shieldHight2 = (Block_PowerMax == 0 ? _shieldBarHight : math_round(((sec_block2 * _shieldBarHight) / Block_PowerMax)))
    draw_sprite_part(s_UIP_shieldbar, (0 + _colorchange), 0, (_shieldBarHight - _shieldHight), _shieldBarWidth, _shieldHight, (other.x + 2), ((other.y + 2) + (_shieldBarHight - _shieldHight)))
    if (Block_Power > 0 && Block_Power < Block_PowerMax)
        draw_sprite_part(s_UIP_shieldbar, (1 + _colorchange), 0, ((_shieldBarHight - _shieldHight) - 1), _shieldBarWidth, (_shieldHight + 1), (other.x + 2), (((other.y + 2) + (_shieldBarHight - _shieldHight)) - 1))
    draw_sprite_part(s_UIP_shieldbar, (0 + _colorchange), 0, (_shieldBarHight - _shieldHight2), _shieldBarWidth, _shieldHight2, (other.x + 2), ((other.y + 2) + (_shieldBarHight - _shieldHight2)))
    scr_drawText(((other.x + 2) + (_shieldBarWidth / 2)), ((other.y + 2) + (_shieldBarHight / 2)), string(math_round((Block_Power + global.magalomania_value))), c_white, fa_center, fa_middle)
}
