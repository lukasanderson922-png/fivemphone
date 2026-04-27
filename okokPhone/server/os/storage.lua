local L0_1, L1_1
L0_1 = {}
PhoneStorage = L0_1
L0_1 = PhoneStorage
function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = GetResourceKvpString
  L3_2 = "phone:%s"
  L4_2 = L3_2
  L3_2 = L3_2.format
  L5_2 = A0_2
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  if L2_2 then
    L3_2 = json
    L3_2 = L3_2.decode
    L4_2 = L2_2
    L3_2 = L3_2(L4_2)
    L2_2 = L3_2
    if A1_2 then
      L3_2 = L2_2[A1_2]
      return L3_2
    end
    return L2_2
  end
end
L0_1.getData = L1_1
L0_1 = PhoneStorage
function L1_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = GetResourceKvpString
  L4_2 = "phone:%s"
  L5_2 = L4_2
  L4_2 = L4_2.format
  L6_2 = A0_2
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2, L6_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2)
  if L3_2 then
    L4_2 = json
    L4_2 = L4_2.decode
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    L3_2 = L4_2
    L3_2[A1_2] = A2_2
    L4_2 = SetResourceKvp
    L5_2 = "phone:%s"
    L6_2 = L5_2
    L5_2 = L5_2.format
    L7_2 = A0_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = json
    L6_2 = L6_2.encode
    L7_2 = L3_2
    L6_2, L7_2 = L6_2(L7_2)
    L4_2(L5_2, L6_2, L7_2)
  else
    L4_2 = SetResourceKvp
    L5_2 = "phone:%s"
    L6_2 = L5_2
    L5_2 = L5_2.format
    L7_2 = A0_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = json
    L6_2 = L6_2.encode
    L7_2 = {}
    L7_2[A1_2] = A2_2
    L6_2, L7_2 = L6_2(L7_2)
    L4_2(L5_2, L6_2, L7_2)
  end
end
L0_1.setData = L1_1
