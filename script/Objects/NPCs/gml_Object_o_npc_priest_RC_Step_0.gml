event_inherited();

if (sprite_index == s_RC_Priest_shoot && image_index >= 12 && !cutscene_shot_crossbow)
{
    scr_cutscene_black_tablet_create_bolt_shot();
    cutscene_shot_crossbow = true;
}

if (instance_exists(o_aeontabula_ritual))
{
    if (!ritual_tabula_visible && (sprite_index == s_RC_Priest_tablet_ritual_loop || (sprite_index == s_RC_Priest_tablet_ritual_start && image_index >= 4)))
    {
        if (!ritual_tabula_visible)
        {
            with (o_aeontabula_ritual)
                visible = true;
            
            ritual_tabula_visible = true;
        }
    }
}
