event_inherited();
var _ownerIsHiddenNext = owner.isHidden;

if (ownerIsHidden != _ownerIsHiddenNext)
{
    ownerIsGround = _ownerIsHiddenNext ? -999 : owner.isGround;
    event_user(9);
    ownerIsHidden = _ownerIsHiddenNext;
}
