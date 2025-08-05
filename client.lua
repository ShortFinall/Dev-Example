local function promptForMetadata()
    local input = lib.inputDialog('Enter Note', {
        { type = 'input', label = 'Note', required = true }
    })

    if not input or not input[1] then return nil end

    return input[1]
end

RegisterNetEvent('custom_item_metadata:useItem', function(item)
    local note = item.metadata and item.metadata.note

    if note then
        lib.notify({ description = 'This item says: ' .. note, type = 'info' })
    else
        local newNote = promptForMetadata()
        if newNote then
            TriggerServerEvent('custom_item_metadata:updateMetadata', item.slot, newNote)
        end
    end
end)
