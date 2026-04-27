local L0_1, L1_1, L2_1
L0_1 = RegisterServerCallback
L1_1 = "notes:getNotes"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.getEquippedImei
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = Phones
    L3_2 = L2_2
    L2_2 = L2_2.getPhoneDataByKey
    L4_2 = L1_2
    L5_2 = "notes"
    L2_2 = L2_2(L3_2, L4_2, L5_2)
  end
  return L2_2
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerCallback
L1_1 = "notes:updateNotes"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = MySQL
  L3_2 = L3_2.update
  L4_2 = "UPDATE okokphone_phones SET notes = ? WHERE imei = ?"
  L5_2 = {}
  L6_2 = json
  L6_2 = L6_2.encode
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  L7_2 = L2_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L3_2(L4_2, L5_2)
  L3_2 = true
  return L3_2
end
L0_1(L1_1, L2_1)
