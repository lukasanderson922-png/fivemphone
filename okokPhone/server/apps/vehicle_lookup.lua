local L0_1, L1_1, L2_1
L0_1 = RegisterServerCallback
L1_1 = "vehicle_lookup:findOwner"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getVehicleOwnerInfo
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = nil
  L4_2 = Config
  L4_2 = L4_2.VehicleLookup
  L4_2 = L4_2.show_phone_number
  if L4_2 then
    L4_2 = Phones
    L5_2 = L4_2
    L4_2 = L4_2.getLastPhoneUsed
    L6_2 = L2_2.charId
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      L5_2 = MySQL
      L5_2 = L5_2.prepare
      L5_2 = L5_2.await
      L6_2 = "SELECT phone_number FROM okokphone_phones WHERE imei = ?"
      L7_2 = {}
      L8_2 = L4_2
      L7_2[1] = L8_2
      L5_2 = L5_2(L6_2, L7_2)
      L3_2 = L5_2 or L3_2
      if not L5_2 then
        L3_2 = nil
      end
    end
  end
  L4_2 = {}
  L5_2 = L2_2.name
  L4_2.name = L5_2
  L4_2.phoneNumber = L3_2
  return L4_2
end
L0_1(L1_1, L2_1)
