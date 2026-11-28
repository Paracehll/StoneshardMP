event_inherited();

with (o_checkbox)
    event_user(1);

with (o_combobox)
    event_user(1);

with (o_UIP_slider)
    event_user(0);

ini_open("UIPlus.ini");
ini_write_real("settings", "secondBar", global.secondSkillBar);
ini_write_real("settings", "bleed", global.bleedIndicator);
ini_write_real("settings", "stagger", global.staggIndicator);
ini_write_real("settings", "immobilize", global.immobIndicator);
ini_write_real("settings", "comparison", global.gearComp);
ini_write_real("settings", "clock", global.clockActive);
ini_write_real("settings", "hunger", global.hungerbuff);
ini_write_real("settings", "thirst", global.thirstbuff);
ini_write_real("settings", "shieldBar", global.shieldbar);
ini_write_real("settings", "speed", global.speedslider);
ini_write_real("settings", "bookBar", global.bookbar);
ini_write_real("settings", "speedToggle", global.speedToggle);
ini_write_real("settings", "speedSecond", global.speedother);
ini_write_real("settings", "getSome", global.getsomeActive);
ini_write_real("settings", "colorBar", global.colorbar);
ini_write_real("settings", "ruler", global.ruler);
ini_write_real("settings", "crafting", global.UIPcrafting);
ini_write_real("settings", "ammo", global.ammocount);
ini_write_real("settings", "hitcount", global.hitcount);
ini_close();
