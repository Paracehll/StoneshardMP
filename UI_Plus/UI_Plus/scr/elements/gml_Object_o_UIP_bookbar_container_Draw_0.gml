draw_self()
var _colorchange = (global.colorbar * 2)
with (o_player)
{
    if (sec_backfire > Backfire_Damage)
        sec_backfire = lerp(sec_backfire, Backfire_Damage, 0.2)
    else if (sec_backfire < Backfire_Damage)
        sec_backfire = Backfire_Damage
    if (sec_backfire2 < Backfire_Damage)
        sec_backfire2 = lerp(sec_backfire2, Backfire_Damage, 0.2)
    else
        sec_backfire2 = Backfire_Damage
    var _bookBarWidth = sprite_get_width(s_UIP_bookbar)
    var _bookBarHight = sprite_get_height(s_UIP_bookbar)
    var _bookHight = math_round(((sec_backfire * _bookBarHight) / 200))
    var _bookHight2 = math_round(((sec_backfire2 * _bookBarHight) / 200))
    draw_sprite_part(s_UIP_bookbar, (0 + _colorchange), 0, (_bookBarHight - _bookHight), _bookBarWidth, _bookHight, (other.x + 2), ((other.y + 2) + (_bookBarHight - _bookHight)))
    if (Backfire_Damage > 0 && Backfire_Damage < 200)
        draw_sprite_part(s_UIP_bookbar, (1 + _colorchange), 0, ((_bookBarHight - _bookHight) - 1), _bookBarWidth, (_bookHight + 1), (other.x + 2), (((other.y + 2) + (_bookBarHight - _bookHight)) - 1))
    draw_sprite_part(s_UIP_bookbar, (0 + _colorchange), 0, (_bookBarHight - _bookHight2), _bookBarWidth, _bookHight2, (other.x + 2), ((other.y + 2) + (_bookBarHight - _bookHight2)))
    scr_drawText(((other.x + 2) + (_bookBarWidth / 2)), ((other.y + 2) + (_bookBarHight / 2)), (string(Backfire_Damage) + "%"), c_white, fa_center, fa_middle)
}
