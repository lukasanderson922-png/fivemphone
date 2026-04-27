local L0_1, L1_1, L2_1, L3_1
L0_1 = {}
L1_1 = RegisterNetEventOK
L2_1 = "qrCodeScanned"
function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L1_2 = tonumber
  L2_2 = source
  L1_2 = L1_2(L2_2)
  L2_2 = L0_1
  L2_2 = L2_2[A0_2]
  if not L2_2 then
    return
  end
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getPlayerObject
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = Utils
    L4_2 = L3_2
    L3_2 = L3_2.getCharacterId
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  if L3_2 then
    L4_2 = L0_1
    L4_2 = L4_2[A0_2]
    L4_2 = L4_2.redeemers
    L4_2 = L4_2[L3_2]
    if not L4_2 then
      goto lbl_28
    end
  end
  do return end
  ::lbl_28::
  L4_2 = L0_1
  L4_2 = L4_2[A0_2]
  L5_2 = L4_2.count
  L5_2 = L5_2 - 1
  L4_2.count = L5_2
  L4_2 = L0_1
  L4_2 = L4_2[A0_2]
  L4_2 = L4_2.redeemers
  L4_2[L3_2] = true
  L4_2 = L0_1
  L4_2 = L4_2[A0_2]
  L4_2 = L4_2.cb
  L5_2 = L1_2
  L4_2(L5_2)
  L4_2 = L0_1
  L4_2 = L4_2[A0_2]
  L4_2 = L4_2.count
  if 0 == L4_2 then
    L4_2 = L0_1
    L4_2 = L4_2[A0_2]
    L4_2 = L4_2.finishCb
    if L4_2 then
      L4_2 = {}
      L5_2 = pairs
      L6_2 = L0_1
      L6_2 = L6_2[A0_2]
      L6_2 = L6_2.redeemers
      L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
      for L9_2 in L5_2, L6_2, L7_2, L8_2 do
        L10_2 = table
        L10_2 = L10_2.insert
        L11_2 = L4_2
        L12_2 = L9_2
        L10_2(L11_2, L12_2)
      end
      L5_2 = CreateThread
      function L6_2()
        local L0_3, L1_3
        L1_3 = A0_2
        L0_3 = L0_1
        L0_3 = L0_3[L1_3]
        L0_3 = L0_3.finishCb
        L1_3 = L4_2
        L0_3(L1_3)
      end
      L5_2(L6_2)
      L5_2 = L0_1
      L5_2 = L5_2[A0_2]
      L5_2 = L5_2.finishCb
      L6_2 = L0_1
      L6_2 = L6_2[A0_2]
      L6_2 = L6_2.redeemers
      L5_2(L6_2)
    end
    L4_2 = L0_1
    L4_2[A0_2] = nil
  end
end
L1_1(L2_1, L3_1)
function L1_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2
  L4_2 = L0_1
  L5_2 = {}
  L5_2.count = A1_2
  L5_2.cb = A2_2
  L6_2 = {}
  L5_2.redeemers = L6_2
  L5_2.finishCb = A3_2
  L4_2[A0_2] = L5_2
end
registerQrCode = L1_1
