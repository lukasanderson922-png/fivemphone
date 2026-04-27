local L0_1, L1_1, L2_1
L0_1 = RegisterNUIServerCallback
L1_1 = "find:getOwnedDevices"
L0_1(L1_1)
L0_1 = RegisterNuiCallback
L1_1 = "find:trackDevice"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = triggerServerCallback
  L3_2 = "find:trackDevice"
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = L2_2
    if L3_2 then
      L3_2 = L3_2.coords
    end
    if L3_2 then
      goto lbl_17
    end
  end
  L3_2 = A1_2
  L4_2 = false
  do return L3_2(L4_2) end
  ::lbl_17::
  L3_2 = SetNewWaypoint
  L4_2 = L2_2.coords
  L4_2 = L4_2.x
  L5_2 = L2_2.coords
  L5_2 = L5_2.y
  L3_2(L4_2, L5_2)
  L3_2 = A1_2
  L4_2 = L2_2
  if L4_2 then
    L4_2 = L4_2.type
  end
  L3_2(L4_2)
end
L0_1(L1_1, L2_1)
