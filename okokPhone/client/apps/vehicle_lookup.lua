local L0_1, L1_1, L2_1, L3_1
L0_1 = Ok
L0_1 = L0_1.require
L1_1 = "client.open.functions"
L0_1 = L0_1(L1_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "vehicle_lookup:findOwner"
L1_1(L2_1)
L1_1 = RegisterNuiCallback
L2_1 = "vehicle_lookup:canAccess"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = Config
  L2_2 = L2_2.VehicleLookup
  L2_2 = L2_2.access_restrictions
  L2_2 = L2_2.enabled
  if not L2_2 then
    L2_2 = A1_2
    L3_2 = true
    return L2_2(L3_2)
  end
  L2_2 = L0_1
  L3_2 = L2_2
  L2_2 = L2_2.getJob
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = A1_2
    L4_2 = false
    return L3_2(L4_2)
  end
  L3_2 = A1_2
  L4_2 = Ok
  L4_2 = L4_2.table
  L4_2 = L4_2.contains
  L5_2 = Config
  L5_2 = L5_2.VehicleLookup
  L5_2 = L5_2.access_restrictions
  L5_2 = L5_2.jobs_allowed
  L6_2 = L2_2.name
  L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
  L3_2(L4_2, L5_2, L6_2)
end
L1_1(L2_1, L3_1)
