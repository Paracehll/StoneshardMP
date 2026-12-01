draw_self()
var _colorchange = (global.colorbar * 2)
with (o_player)
{
    if (other.backfire == 0)
    {
        if (sec_block > Block_Power)
            sec_block = lerp(sec_block, Block_Power, 0.2)
        else if (sec_block < Block_Power)
            sec_block = Block_Power
        if (sec_block2 < Block_Power)
            sec_block2 = lerp(sec_block2, Block_Power, 0.2)
        else
            sec_block2 = Block_Power
        var _blockBarWidth = sprite_get_width(s_UIP_blockbar)
        var _barHeight_block = sprite_get_height(s_UIP_blockbar)
        var _blockWidth = (Block_PowerMax == 0 ? _blockBarWidth : math_round(((sec_block * _blockBarWidth) / Block_PowerMax)))
        var _blockWidth2 = (Block_PowerMax == 0 ? _blockBarWidth : math_round(((sec_block2 * _blockBarWidth) / Block_PowerMax)))
        draw_sprite_part(s_UIP_blockbar, (0 + _colorchange), 0, 0, _blockWidth, _barHeight_block, (other.x + 10), (other.y + 5))
        if (Block_Power > 0 && Block_Power < Block_PowerMax)
            draw_sprite_part(s_UIP_blockbar, (1 + _colorchange), 0, 0, (_blockWidth + 1), _barHeight_block, (other.x + 10), (other.y + 5))
        draw_sprite_part(s_UIP_blockbar, (0 + _colorchange), 0, 0, _blockWidth2, _barHeight_block, (other.x + 10), (other.y + 5))
        scr_drawText(((other.x + 10) + (_blockBarWidth / 2)), ((other.y + 5) + (_barHeight_block / 2)), ((string(math_round((Block_Power + global.magalomania_value))) + "/") + string(math_round((Block_PowerMax + global.magalomania_value)))), c_white, fa_center, fa_middle, global.f_digits)
    }
    else
    {
        if (sec_backfire > Backfire_Damage)
            sec_backfire = lerp(sec_backfire, Backfire_Damage, 0.2)
        else if (sec_backfire < Backfire_Damage)
            sec_backfire = Backfire_Damage
        if (sec_backfire2 < Backfire_Damage)
            sec_backfire2 = lerp(sec_backfire2, Backfire_Damage, 0.2)
        else
            sec_backfire2 = Backfire_Damage
        var _fireBarWidth = sprite_get_width(s_UIP_firebar)
        var _fireBarHight = sprite_get_height(s_UIP_firebar)
        var _fireWidth = math_round(((sec_backfire * _fireBarWidth) / 200))
        var _fireWidth2 = math_round(((sec_backfire2 * _fireBarWidth) / 200))
        draw_sprite_part(s_UIP_firebar, (0 + _colorchange), 0, 0, _fireWidth, _fireBarHight, (other.x + 10), (other.y + 5))
        if (Backfire_Damage > 0 && Backfire_Damage < 200)
            draw_sprite_part(s_UIP_firebar, (1 + _colorchange), 0, 0, (_fireWidth + 1), _fireBarHight, (other.x + 10), (other.y + 5))
        draw_sprite_part(s_UIP_firebar, (0 + _colorchange), 0, 0, _fireWidth2, _fireBarHight, (other.x + 10), (other.y + 5))
        scr_drawText(((other.x + 10) + (_fireBarWidth / 2)), ((other.y + 5) + (_fireBarHight / 2)), (string(Backfire_Damage) + "%"), c_white, fa_center, fa_middle, global.f_digits)
    }
}
