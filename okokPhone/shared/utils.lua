local L0_1, L1_1
L0_1 = {}
L0_1.none = 0
L0_1.waiting = 1
L0_1.starting = 2
L0_1.active = 3
L0_1.ending = 4
L0_1.finished = 5
raceStates = L0_1
function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = math
  L1_2 = L1_2.floor
  L2_2 = A0_2 / 60000
  L1_2 = L1_2(L2_2)
  L2_2 = math
  L2_2 = L2_2.floor
  L3_2 = A0_2 / 1000
  L2_2 = L2_2(L3_2)
  L3_2 = string
  L3_2 = L3_2.format
  L4_2 = "%02d:%02d"
  L5_2 = L1_2
  L6_2 = L2_2
  return L3_2(L4_2, L5_2, L6_2)
end
msToString = L0_1
