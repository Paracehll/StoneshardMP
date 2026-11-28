scr_enemy_create(x, y, 4192, false);
scr_cutscene_stop();
scr_animation_blocker_delete();

if (instance_exists(o_player))
{
    with (o_manticore)
        scr_dialogue_start("boss_manticore");
}

instance_destroy();
scr_allturn();
