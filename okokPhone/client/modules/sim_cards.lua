local L0_1, L1_1, L2_1
L0_1 = RegisterNUIServerCallback
L1_1 = "simcards:getSimCards"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "simcards:swapNumber"
L0_1(L1_1)
L0_1 = RegisterNuiCallback
L1_1 = "closeSim"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = SetNuiFocus
  L3_2 = false
  L4_2 = false
  L2_2(L3_2, L4_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNuiCallback
L1_1 = "simcards:revealNumber"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
  L2_2 = closePhone
  L2_2()
  L2_2 = triggerServerEvent
  L3_2 = "simcards:revealNumber"
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEventOK
L1_1 = "showSimCard"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = SetNuiFocus
  L3_2 = true
  L4_2 = true
  L2_2(L3_2, L4_2)
  L2_2 = fetchNUI
  L3_2 = "showSimCard"
  L4_2 = {}
  L4_2.phoneNumber = A0_2
  L4_2.isNew = A1_2
  L2_2(L3_2, L4_2)
end
L0_1(L1_1, L2_1)
