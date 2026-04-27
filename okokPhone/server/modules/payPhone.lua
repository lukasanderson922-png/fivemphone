local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = Config
L0_1 = L0_1.Payphone
L0_1 = L0_1.enabled
if not L0_1 then
  return
end
L0_1 = Config
L0_1 = L0_1.Payphone
L0_1 = L0_1.money_account
L1_1 = Config
L1_1 = L1_1.Payphone
L1_1 = L1_1.cost_per_minute
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = Utils
  L2_2 = L1_2
  L1_2 = L1_2.getPlayerObject
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getAccountMoney
  L4_2 = L0_1
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L1_1
  if L2_2 < L3_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = Utils
  L4_2 = L3_2
  L3_2 = L3_2.removeAccountMoney
  L5_2 = L0_1
  L6_2 = L1_1
  L7_2 = L1_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = true
  return L3_2
end
function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = Utils
  L2_2 = L1_2
  L1_2 = L1_2.getPlayerObject
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getAccountMoney
  L4_2 = L0_1
  L5_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2, L5_2)
  L3_2 = L1_1
  L3_2 = L2_2 >= L3_2
  return L3_2
end
L4_1 = exports
L5_1 = "payPhone:charge"
L6_1 = L2_1
L4_1(L5_1, L6_1)
L4_1 = exports
L5_1 = "payPhone:hasMinimumBalance"
L6_1 = L3_1
L4_1(L5_1, L6_1)
L4_1 = RegisterServerCallback
L5_1 = "payPhone:hasMinimumBalance"
function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1
  L2_2 = A0_2
  return L1_2(L2_2)
end
L4_1(L5_1, L6_1)
L4_1 = {}
L5_1 = SetTimeout
L6_1 = 2000
function L7_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L0_2 = false
  L1_2 = ipairs
  L2_2 = Config
  L2_2 = L2_2.Payphone
  L2_2 = L2_2.spawn_locations
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = type
    L8_2 = L6_2.model
    L7_2 = L7_2(L8_2)
    if "string" == L7_2 then
      L7_2 = joaat
      L8_2 = L6_2.model
      L7_2 = L7_2(L8_2)
      if L7_2 then
        goto lbl_19
      end
    end
    L7_2 = L6_2.model
    ::lbl_19::
    L8_2 = L6_2.coords
    L9_2 = CreateObjectNoOffset
    L10_2 = L7_2
    L11_2 = L8_2.x
    L12_2 = L8_2.y
    L13_2 = L8_2.z
    L14_2 = true
    L15_2 = true
    L16_2 = false
    L9_2 = L9_2(L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
    L10_2 = xpcall
    function L11_2()
      local L0_3, L1_3, L2_3
      L0_3 = SetEntityOrphanMode
      L1_3 = L9_2
      L2_3 = 2
      L0_3(L1_3, L2_3)
    end
    L12_2 = noop
    L10_2(L11_2, L12_2)
    L10_2 = xpcall
    function L11_2()
      local L0_3, L1_3, L2_3
      L0_3 = SetEntityRemoteSyncedScenesAllowed
      L1_3 = L9_2
      L2_3 = true
      L0_3(L1_3, L2_3)
    end
    function L12_2(A0_3)
      local L1_3
      L0_2 = A0_3
    end
    L10_2(L11_2, L12_2)
    L10_2 = L4_1
    L10_2 = #L10_2
    L11_2 = L10_2 + 1
    L10_2 = L4_1
    L12_2 = {}
    L12_2.entity = L9_2
    L12_2.coords = L8_2
    L10_2[L11_2] = L12_2
  end
  if L0_2 then
    L1_2 = Ok
    L1_2 = L1_2.print
    L1_2 = L1_2.warn
    L2_2 = "Missing Native Detected. (Payphone animations might not work properly)"
    L1_2(L2_2)
    L1_2 = Ok
    L1_2 = L1_2.print
    L1_2 = L1_2.warn
    L2_2 = "Please consider updating your server to a more recent artifact version."
    L1_2(L2_2)
    L1_2 = Ok
    L1_2 = L1_2.print
    L1_2 = L1_2.warn
    L2_2 = "Luxu Recommends minimum: 13227."
    L1_2(L2_2)
  end
  L1_2 = Wait
  L2_2 = 2000
  L1_2(L2_2)
  L1_2 = ipairs
  L2_2 = L4_1
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = Entity
    L8_2 = L6_2.entity
    L7_2 = L7_2(L8_2)
    L7_2 = L7_2.state
    L8_2 = L7_2
    L7_2 = L7_2.set
    L9_2 = "okokPhone:payphone:entity:heading"
    L10_2 = L6_2.coords
    L10_2 = L10_2.w
    L11_2 = true
    L7_2(L8_2, L9_2, L10_2, L11_2)
  end
end
L5_1(L6_1, L7_1)
L5_1 = AddEventHandler
L6_1 = "onResourceStop"
function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = ResourceName
  if A0_2 ~= L1_2 then
    return
  end
  L1_2 = ipairs
  L2_2 = L4_1
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = DeleteEntity
    L8_2 = L6_2.entity
    L7_2(L8_2)
  end
end
L5_1(L6_1, L7_1)
