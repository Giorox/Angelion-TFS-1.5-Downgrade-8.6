local escapeDestination = {x=32701, y=31639, z=6}
local resetDestination = {x=32818, y=31599, z=9}
local basinPosition = {x=32816, y=31601, z=9}
local dragonFetish = 2319

function onStepIn(creature, item, position, fromPosition)
	if not creature:isPlayer() or creature:isInGhostMode() then
		return true
	end

    -- Check if a "Dragon Fetish" is in the basin, if not, send back
    if not Tile(basinPosition):getItemById(dragonFetish) then
        creature:teleportTo(resetDestination, false)
        creature:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
        return true
    end

    -- Everything correct? Destroy Dragon Fetish and Send to Ab'Dendriel
    Tile(basinPosition):getItemById(dragonFetish):remove()
    Position(basinPosition):sendMagicEffect(CONST_ME_FIREAREA)
    creature:teleportTo(escapeDestination, false)
    creature:getPosition():sendMagicEffect(CONST_ME_TELEPORT)
    creature:setStorageValue(Storage.Dragonfetish, 0)
	return true
end