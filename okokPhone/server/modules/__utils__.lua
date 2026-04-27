local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = TriggerClientEvent
L1_1 = pcall
L2_1 = {}
L3_1 = "__okokPhone_cb_%s"
L4_1 = RegisterNetEvent
L6_1 = L3_1
L5_1 = L3_1.format
L7_1 = ResourceName
L5_1 = L5_1(L6_1, L7_1)
function L6_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = L2_1
  L1_2 = L1_2[A0_2]
  if not L1_2 then
    return
  end
  L2_2 = L2_1
  L2_2[A0_2] = nil
  L2_2 = L1_2
  L3_2 = ...
  L2_2(L3_2)
end
L4_1(L5_1, L6_1)
function L4_1(A0_2, A1_2, ...)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  if not A0_2 then
    if A1_2 then
      L2_2 = print
      L3_2 = [[
^1SCRIPT ERROR: %s^0
%s]]
      L4_2 = L3_2
      L3_2 = L3_2.format
      L5_2 = A1_2
      L6_2 = Citizen
      L6_2 = L6_2.InvokeNative
      L7_2 = 3607903178
      L8_2 = nil
      L9_2 = 0
      L10_2 = Citizen
      L10_2 = L10_2.ResultAsString
      L10_2 = L10_2()
      L6_2 = L6_2(L7_2, L8_2, L9_2, L10_2)
      if not L6_2 then
        L6_2 = ""
      end
      L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L3_2(L4_2, L5_2, L6_2)
      return L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
    end
    L2_2 = false
    return L2_2
  end
  L2_2 = A1_2
  L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = ...
  return L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
end
function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = "okokPhone:Server:"
  L3_2 = A0_2
  L2_2 = L2_2 .. L3_2
  L3_2 = RegisterNetEvent
  L4_2 = L3_1
  L5_2 = L4_2
  L4_2 = L4_2.format
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  function L5_2(A0_3, A1_3, ...)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L2_3 = source
    L3_3 = L0_1
    L4_3 = L3_1
    L5_3 = L4_3
    L4_3 = L4_3.format
    L6_3 = A0_3
    L4_3 = L4_3(L5_3, L6_3)
    L5_3 = L2_3
    L6_3 = A1_3
    L7_3 = L4_1
    L8_3 = L1_1
    L9_3 = A1_2
    L10_3 = L2_3
    L11_3 = ...
    L8_3, L9_3, L10_3, L11_3 = L8_3(L9_3, L10_3, L11_3)
    L7_3, L8_3, L9_3, L10_3, L11_3 = L7_3(L8_3, L9_3, L10_3, L11_3)
    L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3)
  end
  L3_2(L4_2, L5_2)
end
RegisterServerCallback = L5_1
function L5_1(A0_2, A1_2, ...)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = L0_1
  L3_2 = "okokPhone:Client:"
  L4_2 = A0_2
  L3_2 = L3_2 .. L4_2
  L4_2 = A1_2
  L5_2 = ...
  L2_2(L3_2, L4_2, L5_2)
end
triggerClientEvent = L5_1
function L5_1(A0_2)
  local L1_2, L2_2
  L1_2 = exports
  L2_2 = ResourceName
  L1_2 = L1_2[L2_2]
  L1_2 = L1_2.genTimestamp
  L2_2 = A0_2
  return L1_2(L2_2)
end
genTimestamp = L5_1
function L5_1()
  local L0_2, L1_2, L2_2
  L0_2 = math
  L0_2 = L0_2.floor
  L1_2 = exports
  L2_2 = ResourceName
  L1_2 = L1_2[L2_2]
  L1_2 = L1_2.getTimeMs
  L1_2, L2_2 = L1_2()
  return L0_2(L1_2, L2_2)
end
getTimeMs = L5_1
function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = RegisterNetEvent
  L3_2 = "okokPhone:Server:"
  L4_2 = A0_2
  L3_2 = L3_2 .. L4_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end
RegisterNetEventOK = L5_1
function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = AddEventHandler
  L3_2 = "okokPhone:Server:"
  L4_2 = A0_2
  L3_2 = L3_2 .. L4_2
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end
addEventHandlerOK = L5_1
