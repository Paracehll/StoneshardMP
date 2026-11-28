var _tent2IsOpen = scr_caravanUpgradeIsOpen("Tent2");
var _tent3IsOpen = scr_caravanUpgradeIsOpen("Tent3");
var _incenseIsOpen = scr_caravanUpgradeIsOpen("Incense");
var _herbsIsOpen = scr_caravanUpgradeIsOpen("Herbs");
var _foragingIsOpen = scr_caravanUpgradeIsOpen("Foraging");
var _hungerModifier = 1;
var _thirstyModifier = 1;
var _intoxicModifier = 1;
var _immunityModifier = (1 * _herbsIsOpen) + (0.5 * _foragingIsOpen * _herbsIsOpen);
var _painModifier = 1;
var _moraleModifier = 1 + _incenseIsOpen;
var _sanityModifier = 1 + _incenseIsOpen;
var _healthModifier = 1 + (0.5 * _herbsIsOpen) + (0.5 * _foragingIsOpen * _herbsIsOpen);
var _bodypartModifier = 1 + (0.5 * _herbsIsOpen) + (0.5 * _foragingIsOpen * _herbsIsOpen);
var _fatigueModifier = 0.5 + (0.5 * _tent2IsOpen) + (0.5 * _tent3IsOpen);
var _sleepModifier = 1;
scr_lifeParamsUpdate(sleepHours, _hungerModifier, _thirstyModifier, _intoxicModifier, _immunityModifier, _painModifier, _moraleModifier, _sanityModifier, _healthModifier, _bodypartModifier, _fatigueModifier, _sleepModifier);

if (!scr_globaltile_situation_exists("nightmares"))
{
    var _duration = _tent2IsOpen ? (150 * sleepHours) : (120 * sleepHours);
    var _maxDuration = _tent3IsOpen ? 1800 : 1500;
    scr_modifier_change(5376, 6057, _duration, _maxDuration);
}

if (_incenseIsOpen && sleepHours > 0)
    scr_psy_negative_states_remove();
