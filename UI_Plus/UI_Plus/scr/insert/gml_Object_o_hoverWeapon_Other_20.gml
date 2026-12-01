    var _attributesArray = other.attributesArray
    var compID = scr_hoverWeaponGetComparisonID(id)
    var _cursedAttributesArrayCOMP = scr_hoversGetCursedAttributes()
    var _enchantedAttributesArrayCOMP = scr_hoversGetEnchantedAttributes()
    var _attributesArrayCOMP = -4
    var _comp = -4
    if (other.comped != noone)
    {
        with (other.compingTo)
        {
            sentData = _attributesArray
            with (parent)
                contentRecreate = 1
        }
        with (other.comped)
        {
            with (owner)
                _comp = id
        }
        other.attributesArrayCOMP = other.sentData
    }
    else if compID
    {
        with (compID)
            _comp = id
        other.attributesArrayCOMP = other.sentData
        with (hoverComparisonID)
            contentRender.sentData = _attributesArray
    }
    other.comp = _comp