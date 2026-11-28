scr_enemy_choose_sprite([3342, 3433, 1337]);
event_inherited();
scr_param("Proselyte Martyr Dead");
Body_Parts_Exist = false;
ds_list_add(lock_turn, true);
ds_list_add(lock_attack, true);
corpse_type = 3796;
is_life = false;
inside_particles = 3781;
particles = [];
scr_particle_init(15, random_range(3, 4), 3781);
scr_particle_init(13009, random_range(3, 5), 3781);
scr_particle_init(8, random_range(3, 5), 3781);
ai_is_on = false;
can_speak = false;
critDeathAnimationFraction = "";
alert_snd = -4;
emo_death_sound = -4;
__dsDebuggerListClear(emo_sound);
__dsDebuggerListClear(cought_list);
scr_create_skill_passive(7670);

loot_script = function()
{
    scr_weapon_loot(scr_find_weapon_params(1, 1, choose("Ring", "Amulet")), x, y, 3, UnknownEnum.Value_1);
    scr_loot(choose(4501, 2268), x, y, 33);
    scr_loot(choose(4447, 4450, 4454), x, y, 3);
};

enum UnknownEnum
{
    Value_1 = 1
}
