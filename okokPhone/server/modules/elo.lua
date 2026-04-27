local L0_1, L1_1
function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
  L1_2 = {}
  L2_2 = 0
  function L3_2(A0_3, A1_3, A2_3)
    local L3_3, L4_3, L5_3, L6_3, L7_3
    L3_3 = Config
    L3_3 = L3_3.Racing
    L3_3 = L3_3.public_races
    L3_3 = L3_3.elo
    L3_3 = L3_3.kFactor
    L4_3 = 1
    L4_3 = L4_3 / A2_3
    L5_3 = A2_3 - A1_3
    L5_3 = L5_3 + 1
    L5_3 = L5_3 / A2_3
    L6_3 = math
    L6_3 = L6_3.floor
    L7_3 = L5_3 - L4_3
    L7_3 = L3_3 * L7_3
    L7_3 = A0_3 + L7_3
    return L6_3(L7_3)
  end
  L4_2 = table
  L4_2 = L4_2.sort
  L5_2 = A0_2
  function L6_2(A0_3, A1_3)
    local L2_3, L3_3
    L2_3 = A0_3.finished
    if not L2_3 then
      L2_3 = A1_3.finished
      if not L2_3 then
        L2_3 = A0_3.elo
        L3_3 = A1_3.elo
        L2_3 = L2_3 > L3_3
        return L2_3
    end
    else
      L2_3 = A0_3.finished
      if not L2_3 then
        L2_3 = false
        return L2_3
      else
        L2_3 = A1_3.finished
        if not L2_3 then
          L2_3 = true
          return L2_3
        else
          L2_3 = A0_3.finishTime
          L3_3 = A1_3.finishTime
          L2_3 = L2_3 < L3_3
          return L2_3
        end
      end
    end
  end
  L4_2(L5_2, L6_2)
  L4_2 = ipairs
  L5_2 = A0_2
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
  for L8_2, L9_2 in L4_2, L5_2, L6_2, L7_2 do
    L10_2 = {}
    L11_2 = L9_2.userId
    L10_2.userId = L11_2
    L10_2.position = L8_2
    L11_2 = L9_2.finishTime
    L10_2.finishTime = L11_2
    L11_2 = L9_2.finishTime
    L11_2 = -1 == L11_2
    L10_2.dnf = L11_2
    L11_2 = L9_2.elo
    L10_2.oldElo = L11_2
    L10_2.payout = 0
    L11_2 = L9_2.finished
    L10_2.finished = L11_2
    L11_2 = L10_2.dnf
    if L11_2 then
      L2_2 = L2_2 + 1
    end
    L11_2 = L3_2
    L12_2 = L9_2.elo
    L13_2 = L8_2
    L14_2 = #A0_2
    L11_2 = L11_2(L12_2, L13_2, L14_2)
    L10_2.newElo = L11_2
    L11_2 = L10_2.newElo
    L12_2 = L10_2.oldElo
    L11_2 = L11_2 - L12_2
    L10_2.eloDiff = L11_2
    L11_2 = table
    L11_2 = L11_2.insert
    L12_2 = L1_2
    L13_2 = L10_2
    L11_2(L12_2, L13_2)
  end
  L4_2 = L1_2
  L5_2 = L2_2
  return L4_2, L5_2
end
calculate_race_results = L0_1
function L0_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = Config
  L1_2 = L1_2.Racing
  L1_2 = L1_2.public_races
  L1_2 = L1_2.elo
  L1_2 = L1_2.abandonPenalty
  L2_2 = MySQL
  L2_2 = L2_2.single
  L3_2 = "SELECT elo FROM okp_racing_stats WHERE id = ? LIMIT 1"
  L4_2 = {}
  L5_2 = A0_2
  L4_2[1] = L5_2
  function L5_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    if A0_3 then
      L1_3 = A0_3.elo
      L2_3 = math
      L2_3 = L2_3.max
      L3_3 = 0
      L4_3 = L1_2
      L4_3 = L1_3 - L4_3
      L2_3 = L2_3(L3_3, L4_3)
      L3_3 = MySQL
      L3_3 = L3_3.update
      L4_3 = "UPDATE okp_racing_stats SET elo = ?, losses = losses + 1 WHERE id = ?"
      L5_3 = {}
      L6_3 = L2_3
      L7_3 = A0_2
      L5_3[1] = L6_3
      L5_3[2] = L7_3
      L3_3(L4_3, L5_3)
    end
  end
  L2_2(L3_2, L4_2, L5_2)
end
penalizeAbandonedPlayer = L0_1
