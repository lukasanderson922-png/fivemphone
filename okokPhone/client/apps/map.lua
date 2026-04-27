local L0_1, L1_1, L2_1
L0_1 = RegisterNUIServerCallback
L1_1 = "getContactsLocation"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "toggleLocationSharing"
L0_1(L1_1)
L0_1 = RegisterNuiCallback
L1_1 = "map:setWaypoint"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = SetNewWaypoint
  L3_2 = A0_2.x
  L4_2 = A0_2.y
  L2_2(L3_2, L4_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L0_1(L1_1, L2_1)
