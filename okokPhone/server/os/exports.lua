local L0_1, L1_1, L2_1
L0_1 = exports
L1_1 = "getSourceFromEquippedImei"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.findPlayerByEquippedImei
  L3_2 = A0_2
  return L1_2(L2_2, L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "getSourceFromPhoneNumber"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.findPlayerByPhoneNumber
  L3_2 = A0_2
  return L1_2(L2_2, L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "getImeiFromSource"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.getEquippedImei
  L3_2 = A0_2
  return L1_2(L2_2, L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "getEquippedPhones"
function L2_1()
  local L0_2, L1_2
  L0_2 = Ok
  L0_2 = L0_2.table
  L0_2 = L0_2.deepclone
  L1_2 = Phones
  L1_2 = L1_2.equipped
  return L0_2(L1_2)
end
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "getPhoneNumberFromSource"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.getPhoneNumber
  L3_2 = A0_2
  return L1_2(L2_2, L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "generatePhoneNumber"
L2_1 = genPhoneNumber
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "getPhoneDataFromImei"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.getPhoneData
  L3_2 = A0_2
  return L1_2(L2_2, L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "updatePincode"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.updatePincode
  L4_2 = A0_2
  L5_2 = A1_2
  return L2_2(L3_2, L4_2, L5_2)
end
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "deletePhone"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.wipePhone
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "toggleVAccountVerification"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = toggleAccountVerification
  L3_2 = A0_2
  L4_2 = A1_2
  return L2_2(L3_2, L4_2)
end
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "createArticle"
function L2_1(A0_2)
  local L1_2, L2_2
  L1_2 = createArticle
  L2_2 = A0_2
  L1_2(L2_2)
end
L0_1(L1_1, L2_1)
L0_1 = exports
L1_1 = "registerQrCode"
L2_1 = registerQrCode
L0_1(L1_1, L2_1)
