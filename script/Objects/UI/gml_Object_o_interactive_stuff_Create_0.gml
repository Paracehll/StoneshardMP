event_inherited();
hasOwner = false;
cursor = 2143;
ArmorDurability = 100;
open_skill = 6396;
open_consume = 5237;
is_fog_opened = false;

try
{
    ds_grid_set(o_controller.posgrid, x / 26, y / 26, id);
}
catch (_error)
{
    __show_debug_message("Сould not find any instance o_controller");
}

cursor = 0;
diss = 0;
interract = false;
scr_set_hl();
DEF = 0;
PRR = 0;
CTA = 0;
EVS = -100;
scr_damage_init();
scr_cursorInteractionSpriteInteractive();
