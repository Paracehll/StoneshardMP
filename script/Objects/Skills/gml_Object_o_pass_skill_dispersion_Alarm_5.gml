damage = magic_damage + nature_damage;

with (owner)
    scr_restore_mp(id, other.damage, scr_actionsLogGetName(other.id));
