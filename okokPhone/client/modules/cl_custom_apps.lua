local L0_1, L1_1, L2_1, L3_1
function L0_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Config
  L1_2 = L1_2.apps
  L2_2 = A0_2.id
  L1_2[L2_2] = A0_2
  L1_2 = fetchNUI
  L2_2 = "loadApp"
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end
L1_1 = exports
L2_1 = "loadApp"
L3_1 = L0_1
L1_1(L2_1, L3_1)
