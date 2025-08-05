local ox_inventory = exports.ox_inventory

RegisterServerEvent('custom_item_metadata:updateMetadata')
AddEventHandler('custom_item_metadata:updateMetadata', function(slot, note)
    local src = source
    if not note or note == '' then return end

    ox_inventory:SetInventoryMetadata(src, slot, {
        note = note
    })
end)

-- Register the usable item
ox_inventory:registerUsableItem(Config.ItemName, function(data, slot)
    TriggerClientEvent('custom_item_metadata:useItem', data.source, {
        metadata = data.metadata,
        slot = slot
    })
end)
