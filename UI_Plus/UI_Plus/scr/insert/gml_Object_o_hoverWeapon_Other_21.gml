    {
        if (global.gearComp == 1)
		{
            scr_hoversDrawWeaponAttributes(other.contentX, (other.contentY + _offsetY), other.contentWidth, other.fontDmgHeight, other.spaceHeight, other.attributesArray, other.textScale, other.attributesArrayCOMP, (other.comp == -4 ? id : other.comp))
        }
		else
		{        
			scr_hoversDrawWeaponAttributes(other.contentX, (other.contentY + _offsetY), other.contentWidth, other.fontDmgHeight, other.spaceHeight, other.attributesArray, other.textScale)
		}
	}