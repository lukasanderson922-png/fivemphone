local L0_1, L1_1, L2_1, L3_1, L4_1
L0_1 = Config
L0_1 = L0_1.SimCards
L0_1 = L0_1.enabled
if false == L0_1 then
  return
end
L0_1 = {}
SimCards = L0_1
L0_1 = Config
L0_1 = L0_1.SimCards
L0_1 = L0_1.item_name
L1_1 = SimCards
function L2_1(A0_2)
  local L1_2
  L1_2 = A0_2
  if L1_2 then
    L1_2 = L1_2.metadata
  end
  if L1_2 then
    L1_2 = L1_2.number
  end
  if not L1_2 then
    L1_2 = A0_2
    if L1_2 then
      L1_2 = L1_2.info
    end
    if L1_2 then
      L1_2 = L1_2.number
    end
    if not L1_2 then
      L1_2 = ""
    end
  end
  return L1_2
end
L1_1.GetNumber = L2_1
L1_1 = SimCards
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = Utils
  L2_2 = L1_2
  L1_2 = L1_2.getPlayerInventory
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    return
  end
  L2_2 = {}
  L3_2 = pairs
  L4_2 = L1_2
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = L0_1
    L10_2 = L8_2.name
    if L9_2 == L10_2 then
      L9_2 = table
      L9_2 = L9_2.insert
      L10_2 = L2_2
      L11_2 = {}
      L12_2 = SimCards
      L12_2 = L12_2.GetNumber
      L13_2 = L8_2
      L12_2 = L12_2(L13_2)
      L11_2.number = L12_2
      L12_2 = L8_2.slot
      L11_2.slot = L12_2
      L9_2(L10_2, L11_2)
    end
  end
  return L2_2
end
L1_1.GetSimCards = L2_1
L1_1 = RegisterServerCallback
L2_1 = "simcards:getSimCards"
function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Utils
  L2_2 = L1_2
  L1_2 = L1_2.getPlayerObject
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = SimCards
    L2_2 = L2_2.GetSimCards
    L3_2 = L1_2
    L2_2 = L2_2(L3_2)
  end
  return L2_2
end
L1_1(L2_1, L3_1)
L1_1 = RegisterServerCallback
L2_1 = "simcards:swapNumber"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getPlayerObject
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = Utils
    L4_2 = L3_2
    L3_2 = L3_2.getItemBySlot
    L5_2 = L2_2
    L6_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2, L6_2)
  end
  if not L3_2 or not L2_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = SimCards
  L4_2 = L4_2.GetNumber
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = Phones
  L6_2 = L5_2
  L5_2 = L5_2.getPhoneNumber
  L7_2 = A0_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 or L5_2 == L4_2 then
    L6_2 = false
    return L6_2
  end
  L6_2 = MySQL
  L6_2 = L6_2.scalar
  L6_2 = L6_2.await
  L7_2 = "SELECT imei FROM okokphone_phones WHERE phone_number = ? LIMIT 1"
  L8_2 = {}
  L9_2 = L4_2
  L8_2[1] = L9_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L7_2 = notifyDI
    L8_2 = A0_2
    L9_2 = {}
    L10_2 = Locales
    L10_2 = L10_2.duplicate_number
    L9_2.title = L10_2
    L10_2 = Locales
    L10_2 = L10_2.you_cannot_use_this_number
    L9_2.text = L10_2
    L9_2.duration = 3000
    L9_2.app = "settings"
    L7_2(L8_2, L9_2)
    L7_2 = false
    return L7_2
  end
  L7_2 = Utils
  L8_2 = L7_2
  L7_2 = L7_2.getItemMetadata
  L9_2 = L3_2
  L7_2 = L7_2(L8_2, L9_2)
  L7_2.number = L5_2
  L7_2.description = L5_2
  L8_2 = Utils
  L9_2 = L8_2
  L8_2 = L8_2.setInventorySlotMetadata
  L10_2 = A0_2
  L11_2 = L0_1
  L12_2 = A1_2
  L13_2 = L7_2
  L14_2 = L3_2
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2, L14_2)
  L8_2 = Utils
  L9_2 = L8_2
  L8_2 = L8_2.setPhoneNumber
  L10_2 = L2_2
  L11_2 = L4_2
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = Player
  L9_2 = A0_2
  L8_2 = L8_2(L9_2)
  L8_2 = L8_2.state
  L9_2 = L8_2
  L8_2 = L8_2.set
  L10_2 = "okokPhone:PhoneNumber"
  L11_2 = L4_2
  L12_2 = true
  L8_2(L9_2, L10_2, L11_2, L12_2)
  L8_2 = Phones
  L8_2 = L8_2.equipped
  L9_2 = tostring
  L10_2 = A0_2
  L9_2 = L9_2(L10_2)
  L8_2 = L8_2[L9_2]
  L8_2.phoneNumber = L4_2
  L8_2 = MySQL
  L8_2 = L8_2.prepare
  L8_2 = L8_2.await
  L9_2 = "UPDATE okokphone_phones SET phone_number = ? WHERE phone_number = ?"
  L10_2 = {}
  L11_2 = L4_2
  L12_2 = L5_2
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L8_2(L9_2, L10_2)
  L8_2 = TriggerEvent
  L9_2 = "okokPhone:Server:PhoneSimSwaped"
  L10_2 = A0_2
  L11_2 = L4_2
  L12_2 = L5_2
  L8_2(L9_2, L10_2, L11_2, L12_2)
  L8_2 = true
  return L8_2
end
L1_1(L2_1, L3_1)
L1_1 = RegisterNetEventOK
L2_1 = "simcards:revealNumber"
function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = tonumber
  L2_2 = source
  L1_2 = L1_2(L2_2)
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getPlayerObject
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = Utils
    L4_2 = L3_2
    L3_2 = L3_2.getItemBySlot
    L5_2 = L2_2
    L6_2 = A0_2
    L3_2 = L3_2(L4_2, L5_2, L6_2)
  end
  L4_2 = L3_2 or L4_2
  if L3_2 then
    L4_2 = Utils
    L5_2 = L4_2
    L4_2 = L4_2.getItemMetadata
    L6_2 = L3_2
    L4_2 = L4_2(L5_2, L6_2)
  end
  if not L3_2 or not L4_2 then
    return
  end
  L5_2 = L4_2.number
  L5_2 = nil == L5_2
  if L5_2 then
    L6_2 = genPhoneNumber
    L6_2 = L6_2()
    L4_2.number = L6_2
    L6_2 = L4_2.number
    L4_2.description = L6_2
    L6_2 = Utils
    L7_2 = L6_2
    L6_2 = L6_2.setInventorySlotMetadata
    L8_2 = L1_2
    L9_2 = L0_1
    L10_2 = A0_2
    L11_2 = L4_2
    L12_2 = L3_2
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
  end
  L6_2 = triggerClientEvent
  L7_2 = "showSimCard"
  L8_2 = L1_2
  L9_2 = L4_2.number
  L10_2 = L5_2
  L6_2(L7_2, L8_2, L9_2, L10_2)
end
L1_1(L2_1, L3_1)
L1_1 = Config
L1_1 = L1_1.Inventory
if "ox" == L1_1 then
  L1_1 = exports
  L2_1 = "oxUseSimCard"
  function L3_1(A0_2, A1_2, A2_2, A3_2, A4_2)
    local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
    if "useItem" ~= A0_2 and "usedItem" ~= A0_2 and "usingItem" ~= A0_2 then
      return
    end
    L5_2 = A2_2.id
    L6_2 = A2_2.items
    L6_2 = L6_2[A3_2]
    L6_2 = L6_2.metadata
    L7_2 = type
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    if "table" ~= L7_2 or not L6_2 then
      L7_2 = {}
      L6_2 = L7_2
    end
    L7_2 = L6_2.number
    if not L7_2 then
      L7_2 = genPhoneNumber
      L7_2 = L7_2()
      L6_2.number = L7_2
      L7_2 = L6_2.number
      L6_2.description = L7_2
      L7_2 = exports
      L7_2 = L7_2.ox_inventory
      L8_2 = L7_2
      L7_2 = L7_2.SetMetadata
      L9_2 = L5_2
      L10_2 = A3_2
      L11_2 = L6_2
      L7_2(L8_2, L9_2, L10_2, L11_2)
      L7_2 = triggerClientEvent
      L8_2 = "showSimCard"
      L9_2 = L5_2
      L10_2 = L6_2.number
      L11_2 = true
      return L7_2(L8_2, L9_2, L10_2, L11_2)
    end
    L7_2 = triggerClientEvent
    L8_2 = "showSimCard"
    L9_2 = L5_2
    L10_2 = L6_2.number
    L11_2 = false
    L7_2(L8_2, L9_2, L10_2, L11_2)
  end
  L1_1(L2_1, L3_1)
else
  L1_1 = Utils
  L2_1 = L1_1
  L1_1 = L1_1.registerUsableItem
  L3_1 = L0_1
  function L4_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
    L2_2 = tonumber
    L3_2 = A0_2
    L2_2 = L2_2(L3_2)
    L3_2 = Utils
    L4_2 = L3_2
    L3_2 = L3_2.getItemMetadata
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L3_2.number
    if not L4_2 then
      L4_2 = genPhoneNumber
      L4_2 = L4_2()
      L3_2.number = L4_2
      L4_2 = L3_2.number
      L3_2.description = L4_2
      L4_2 = Utils
      L5_2 = L4_2
      L4_2 = L4_2.setInventorySlotMetadata
      L6_2 = L2_2
      L7_2 = L0_1
      L8_2 = A1_2.slot
      L9_2 = L3_2
      L10_2 = A1_2
      L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
      L4_2 = triggerClientEvent
      L5_2 = "showSimCard"
      L6_2 = L2_2
      L7_2 = L3_2.number
      L8_2 = true
      return L4_2(L5_2, L6_2, L7_2, L8_2)
    end
    L4_2 = triggerClientEvent
    L5_2 = "showSimCard"
    L6_2 = L2_2
    L7_2 = L3_2.number
    L8_2 = false
    L4_2(L5_2, L6_2, L7_2, L8_2)
  end
  L1_1(L2_1, L3_1, L4_1)
end
