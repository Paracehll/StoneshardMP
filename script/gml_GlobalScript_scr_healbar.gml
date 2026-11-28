function scr_healbar(arg0, arg1)
{
    with (o_player)
    {
        var _HP = scr_hoversGetAttributeValue("HP", HP + global.magalomania_value);
        var _MP = scr_hoversGetAttributeValue("MP", MP + global.magalomania_value);
        
        if (sec_hp > _HP)
            sec_hp = lerp(sec_hp, _HP, 0.2);
        else if (sec_hp < _HP)
            sec_hp = _HP;
        
        if (sec_hp2 < _HP)
            sec_hp2 = lerp(sec_hp2, _HP, 0.2);
        else
            sec_hp2 = _HP;
        
        if (sec_mp > _MP)
            sec_mp = lerp(sec_mp, _MP, 0.2);
        else if (sec_mp < _MP)
            sec_mp = _MP;
        
        if (sec_mp2 < _MP)
            sec_mp2 = lerp(sec_mp2, _MP, 0.2);
        else if (sec_mp2 > _MP)
            sec_mp2 = _MP;
        
        var _healthBarWidth = sprite_get_width(s_healthbar);
        var _energyBarWidth = sprite_get_width(s_hp_n);
        var _healthBarHeight = sprite_get_height(s_healthbar);
        var _energyBarHeight = sprite_get_height(s_hp_n);
        var _threshold = Health_Threshold / 100;
        var _energyThreshold = Max_Energy_Threshold / 100;
        var _maxHP = math_round((max_hp * _threshold) + global.magalomania_value);
        var _maxMP = math_round((max_mp * _energyThreshold) + global.magalomania_value);
        var _thresholdWidth = math_round(_healthBarWidth * _threshold);
        var _healthWidth = math_round((_thresholdWidth * sec_hp) / _maxHP);
        var _healthWidth2 = math_round((_thresholdWidth * sec_hp2) / _maxHP);
        var _energyThresholdWidth = math_round(_energyBarWidth * _energyThreshold);
        var _energyWidth = math_round((_energyThresholdWidth * sec_mp) / _maxMP);
        var _energyWidth2 = math_round((_energyThresholdWidth * sec_mp2) / _maxMP);
        
        if (_thresholdWidth < _healthBarWidth)
            draw_sprite_part(s_holdbar, 1, 0, 0, _thresholdWidth + 1, _healthBarHeight, arg0, arg1);
        
        draw_sprite_part(s_holdbar, 0, 0, 0, _thresholdWidth, _healthBarHeight, arg0, arg1);
        draw_sprite_part(s_healthbar, 0, 0, 0, _healthWidth, _healthBarHeight, arg0, arg1);
        
        if (_healthBarWidth != _thresholdWidth || (_HP > 0 && _HP < _maxHP))
            draw_sprite_part(s_healthbar, 1, 0, 0, _healthWidth + 1, _healthBarHeight, arg0, arg1);
        
        draw_sprite_part(s_healthbar, 0, 0, 0, _healthWidth2, _healthBarHeight, arg0, arg1);
        scr_drawText(arg0 + (_healthBarWidth / 2), arg1 + (_healthBarHeight / 2), string(_HP) + "/" + string(_maxHP), 16777215, 1, 1, global.f_digits);
        
        if (_energyThreshold < _energyThresholdWidth)
            draw_sprite_part(s_holdbar_mana, 1, 0, 0, _energyThresholdWidth + 1, _energyBarHeight, arg0 + 163, arg1);
        
        draw_sprite_part(s_holdbar_mana, 0, 0, 0, _energyThresholdWidth, _energyBarHeight, arg0 + 163, arg1);
        draw_sprite_part(s_hp_n, 0, 0, 0, _energyWidth, _energyBarHeight, arg0 + 163, arg1);
        
        if (_energyBarWidth != _energyThreshold || (_MP > 0 && _MP < _maxMP))
            draw_sprite_part(s_hp_n, 1, 0, 0, _energyWidth + 1, _energyBarHeight, arg0 + 163, arg1);
        
        draw_sprite_part(s_hp_n, 0, 0, 0, _energyWidth2, _energyBarHeight, arg0 + 163, arg1);
        scr_drawText(arg0 + (_energyBarWidth / 2) + 163, arg1 + (_energyBarHeight / 2), string(_MP) + "/" + string(_maxMP), 16777215, 1, 1, global.f_digits);
    }
}
