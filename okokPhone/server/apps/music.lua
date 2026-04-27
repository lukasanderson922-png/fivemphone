local L0_1, L1_1, L2_1, L3_1
L0_1 = {}
L1_1 = RegisterServerCallback
L2_1 = "music:getActivePlayers"
function L3_1(A0_2)
  local L1_2
  L1_2 = L0_1
  return L1_2
end
L1_1(L2_1, L3_1)
L1_1 = RegisterNetEventOK
L2_1 = "music:playSong"
function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = tonumber
  L2_2 = source
  L1_2 = L1_2(L2_2)
  L2_2 = L0_1
  L2_2 = L2_2[L1_2]
  if L2_2 then
    L2_2 = L0_1
    L2_2 = L2_2[L1_2]
    L2_2.url = A0_2
    L2_2 = triggerClientEvent
    L3_2 = "music:updateSong"
    L4_2 = -1
    L5_2 = L1_2
    L6_2 = A0_2
    L2_2(L3_2, L4_2, L5_2, L6_2)
    return
  end
  L2_2 = L0_1
  L3_2 = {}
  L3_2.svId = L1_2
  L3_2.url = A0_2
  L4_2 = "okok:music:%s"
  L5_2 = L4_2
  L4_2 = L4_2.format
  L6_2 = L1_2
  L4_2 = L4_2(L5_2, L6_2)
  L3_2.key = L4_2
  L2_2[L1_2] = L3_2
  L2_2 = triggerClientEvent
  L3_2 = "music:playSong"
  L4_2 = -1
  L5_2 = L1_2
  L6_2 = A0_2
  L2_2(L3_2, L4_2, L5_2, L6_2)
end
L1_1(L2_1, L3_1)
