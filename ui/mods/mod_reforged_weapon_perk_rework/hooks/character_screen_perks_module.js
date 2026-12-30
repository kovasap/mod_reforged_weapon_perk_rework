"use strict";

// Visually unlock any perk in higher rows when the backend marks it unlockable
// (e.g., weapon perks with tier requirements removed by the reworked Professional perk).
var WPR_CharacterScreenPerksModule_initPerkTree = CharacterScreenPerksModule.prototype.initPerkTree;
CharacterScreenPerksModule.prototype.initPerkTree = function (_perkTree, _perksUnlocked)
{
	WPR_CharacterScreenPerksModule_initPerkTree.call(this, _perkTree, _perksUnlocked);

	var lockedPerks = this.mDataSource.getLockedPerks(this.mDataSource.getSelectedBrother());
	if (!Array.isArray(lockedPerks))
		return;

	for (var row = 0; row < _perkTree.length; ++row)
	{
		for (var i = 0; i < _perkTree[row].length; ++i)
		{
			var perk = _perkTree[row][i];
			if (!perk.Unlocked && lockedPerks.indexOf(perk.ID) === -1)
			{
				var imageLayer = perk.Container.find('.perk-image-layer:first');
				imageLayer.removeClass('is-locked').addClass('is-unlocked');
			}
		}
	}
};
