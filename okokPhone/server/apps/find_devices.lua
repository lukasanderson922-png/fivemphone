local L0_1, L1_1, L2_1
L0_1 = RegisterServerCallback
L1_1 = "deviceFinder:locateDevice"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getPlayersList
  L2_2 = L2_2(L3_2)
  L3_2 = ipairs
  L4_2 = L2_2
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = Utils
    L10_2 = L9_2
    L9_2 = L9_2.getSourceFromCharacter
    L11_2 = L8_2
    L9_2 = L9_2(L10_2, L11_2)
    L10_2 = L8_2.getInventoryItem
    L11_2 = "phone"
    L10_2 = L10_2(L11_2)
    if L10_2 then
      L11_2 = L10_2.info
      L11_2 = L11_2.imei
      if L11_2 == A1_2 then
        L11_2 = GetPlayerPed
        L12_2 = L9_2
        L11_2 = L11_2(L12_2)
        L12_2 = GetEntityCoords
        L13_2 = L11_2
        L12_2 = L12_2(L13_2)
        L13_2 = {}
        L14_2 = L12_2.x
        L13_2.x = L14_2
        L14_2 = L12_2.y
        L13_2.y = L14_2
        L14_2 = L12_2.z
        L13_2.z = L14_2
        return L13_2
      end
    end
  end
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerCallback
L1_1 = "deviceFinder:removeDevice"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getPlayerObject
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = Utils
    L4_2 = L3_2
    L3_2 = L3_2.getCharacterId
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  if not L3_2 then
    return
  end
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "DELETE FROM okokphone_phones WHERE imei = ?"
  L6_2 = {}
  L7_2 = A1_2
  L6_2[1] = L7_2
  L4_2(L5_2, L6_2)
end
L0_1(L1_1, L2_1)
