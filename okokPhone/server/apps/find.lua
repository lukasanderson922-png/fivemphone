local L0_1, L1_1, L2_1
L0_1 = RegisterServerCallback
L1_1 = "find:getOwnedDevices"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = Utils
  L2_2 = L1_2
  L1_2 = L1_2.getPlayerObject
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = Utils
    L3_2 = L2_2
    L2_2 = L2_2.getCharacterId
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
  end
  L3_2 = MySQL
  L3_2 = L3_2.query
  L3_2 = L3_2.await
  L4_2 = "SELECT imei FROM okokphone_phones WHERE owner = ?"
  L5_2 = {}
  L6_2 = L2_2
  L5_2[1] = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  return L3_2
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerCallback
L1_1 = "find:trackDevice"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  if not A1_2 then
    return
  end
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.findPlayerByEquippedImei
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = GetPlayerPed
    L4_2 = L2_2
    L3_2 = L3_2(L4_2)
    L4_2 = GetEntityCoords
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    L5_2 = {}
    L5_2.type = "current"
    L6_2 = {}
    L7_2 = L4_2.x
    L6_2.x = L7_2
    L7_2 = L4_2.y
    L6_2.y = L7_2
    L7_2 = L4_2.z
    L6_2.z = L7_2
    L5_2.coords = L6_2
    return L5_2
  end
  L3_2 = MySQL
  L3_2 = L3_2.query
  L3_2 = L3_2.await
  L4_2 = "SELECT last_location FROM okokphone_phones WHERE imei = ? LIMIT 1"
  L5_2 = {}
  L6_2 = A1_2
  L5_2[1] = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = L3_2[1]
  if L4_2 then
    L4_2 = {}
    L4_2.type = "last_location"
    L5_2 = json
    L5_2 = L5_2.decode
    L6_2 = L3_2[1]
    L6_2 = L6_2.last_location
    L5_2 = L5_2(L6_2)
    L4_2.coords = L5_2
    return L4_2
  end
end
L0_1(L1_1, L2_1)
