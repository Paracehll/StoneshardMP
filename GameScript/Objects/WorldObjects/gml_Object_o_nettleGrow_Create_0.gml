event_inherited();
inv_object = 5170;

on_take_event = function()
{
    if (instance_exists(o_player))
    {
        if (!o_inv_gloves.children)
        {
            scr_damage_init();
            Caustic_Damage = o_player.max_hp * 0.01;
            var _damage = scr_damage_with_calc(5376, false);
            
            if (_damage > 0)
            {
                scr_actionsLog("nettleBurn", [scr_actionsLogGetName(5376), _damage]);
                scr_pain_change(5376, 4);
            }
        }
    }
};
