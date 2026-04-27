local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1
L0_1 = Ok
L0_1 = L0_1.require
L1_1 = "config.apps.tasty"
L0_1 = L0_1(L1_1)
L1_1 = {}
L2_1 = {}
function L3_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L0_2 = {}
  L1_2 = pairs
  L2_2 = L1_1
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = #L0_2
    L7_2 = L7_2 + 1
    L8_2 = {}
    L9_2 = L6_2.id
    L8_2.id = L9_2
    L9_2 = L6_2.reward
    L8_2.reward = L9_2
    L9_2 = L6_2.pickLabel
    L8_2.pickLabel = L9_2
    L9_2 = L6_2.dropLabel
    L8_2.dropLabel = L9_2
    L9_2 = {}
    L10_2 = L6_2.pickCoords
    L10_2 = L10_2.x
    L9_2.x = L10_2
    L10_2 = L6_2.pickCoords
    L10_2 = L10_2.y
    L9_2.y = L10_2
    L10_2 = L6_2.pickCoords
    L10_2 = L10_2.z
    L9_2.z = L10_2
    L8_2.pickCoords = L9_2
    L9_2 = {}
    L10_2 = L6_2.dropCoords
    L10_2 = L10_2.x
    L9_2.x = L10_2
    L10_2 = L6_2.dropCoords
    L10_2 = L10_2.y
    L9_2.y = L10_2
    L10_2 = L6_2.dropCoords
    L10_2 = L10_2.z
    L9_2.z = L10_2
    L8_2.dropCoords = L9_2
    L0_2[L7_2] = L8_2
  end
  return L0_2
end
function L4_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L0_2 = L0_1.pickups
  L0_2 = #L0_2
  L0_2 = L0_2 * 2
  L1_2 = 1
  L2_2 = L0_2
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = L0_1.pickups
    L5_2 = #L5_2
    L5_2 = L4_2 % L5_2
    L5_2 = L5_2 + 1
    L6_2 = L0_1.pickups
    L6_2 = L6_2[L5_2]
    L7_2 = L0_1.droppoffs
    L8_2 = math
    L8_2 = L8_2.random
    L9_2 = 1
    L10_2 = L0_1.droppoffs
    L10_2 = #L10_2
    L8_2 = L8_2(L9_2, L10_2)
    L7_2 = L7_2[L8_2]
    L8_2 = L6_2.coords
    L9_2 = L7_2.coords
    L8_2 = L8_2 - L9_2
    L8_2 = #L8_2
    L9_2 = math
    L9_2 = L9_2.floor
    L10_2 = L0_1.reward
    L10_2 = L10_2.distance_rate
    L10_2 = L8_2 * L10_2
    L9_2 = L9_2(L10_2)
    L10_2 = L1_1
    L11_2 = {}
    L11_2.id = L4_2
    L12_2 = L6_2.label
    L11_2.pickLabel = L12_2
    L12_2 = L7_2.label
    L11_2.dropLabel = L12_2
    L12_2 = L6_2.coords
    L11_2.pickCoords = L12_2
    L12_2 = L7_2.coords
    L11_2.dropCoords = L12_2
    L11_2.reward = L9_2
    L10_2[L4_2] = L11_2
  end
  L1_2 = triggerClientEvent
  L2_2 = "tasty:newOrders"
  L3_2 = -1
  L4_2 = L3_1
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L4_2()
  L1_2(L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
end
L5_1 = RegisterServerCallback
L6_1 = "tasty:selectOrder"
function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = GetPlayerPed
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = L1_1
  L3_2 = L3_2[A1_2]
  if not L3_2 then
    L3_2 = notifyDI
    L4_2 = A0_2
    L5_2 = {}
    L6_2 = Locales
    L6_2 = L6_2.error
    L5_2.title = L6_2
    L6_2 = Locales
    L6_2 = L6_2.order_not_found
    L5_2.text = L6_2
    L5_2.duration = 5000
    L5_2.app = "tasty"
    L3_2(L4_2, L5_2)
    L3_2 = false
    return L3_2
  end
  L3_2 = GetVehiclePedIsIn
  L4_2 = L2_2
  L5_2 = false
  L3_2 = L3_2(L4_2, L5_2)
  if 0 == L3_2 then
    L3_2 = notifyDI
    L4_2 = A0_2
    L5_2 = {}
    L6_2 = Locales
    L6_2 = L6_2.error
    L5_2.title = L6_2
    L6_2 = Locales
    L6_2 = L6_2.you_need_to_be_driving_a_vehicle
    L5_2.text = L6_2
    L5_2.duration = 5000
    L5_2.app = "tasty"
    L3_2(L4_2, L5_2)
    L3_2 = false
    return L3_2
  end
  L3_2 = Player
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.state
  L3_2 = L3_2["okokPhone:tasty:orderId"]
  if L3_2 then
    L4_2 = L2_1
    L4_2 = L4_2[L3_2]
    if L4_2 then
      L4_2 = notifyDI
      L5_2 = A0_2
      L6_2 = {}
      L7_2 = Locales
      L7_2 = L7_2.error
      L6_2.title = L7_2
      L7_2 = Locales
      L7_2 = L7_2.you_are_already_delivering
      L6_2.text = L7_2
      L6_2.duration = 5000
      L6_2.app = "tasty"
      L4_2(L5_2, L6_2)
      L4_2 = false
      return L4_2
    end
  end
  L4_2 = L2_1
  L5_2 = {}
  L5_2.id = A1_2
  L6_2 = L1_1
  L6_2 = L6_2[A1_2]
  L6_2 = L6_2.pickCoords
  L5_2.pickCoords = L6_2
  L6_2 = L1_1
  L6_2 = L6_2[A1_2]
  L6_2 = L6_2.dropCoords
  L5_2.dropCoords = L6_2
  L6_2 = L1_1
  L6_2 = L6_2[A1_2]
  L6_2 = L6_2.pickLabel
  L5_2.pickLabel = L6_2
  L6_2 = L1_1
  L6_2 = L6_2[A1_2]
  L6_2 = L6_2.dropLabel
  L5_2.dropLabel = L6_2
  L6_2 = L1_1
  L6_2 = L6_2[A1_2]
  L6_2 = L6_2.reward
  L5_2.reward = L6_2
  L6_2 = os
  L6_2 = L6_2.time
  L6_2 = L6_2()
  L5_2.startTime = L6_2
  L5_2.pickTime = ""
  L5_2.dropTime = 0
  L4_2[A1_2] = L5_2
  L4_2 = L1_1
  L4_2[A1_2] = nil
  L4_2 = Player
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2.state
  L5_2 = L4_2
  L4_2 = L4_2.set
  L6_2 = "okokPhone:tasty:orderId"
  L7_2 = A1_2
  L8_2 = false
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L2_1
  L4_2 = L4_2[A1_2]
  return L4_2
end
L5_1(L6_1, L7_1)
L5_1 = RegisterServerCallback
L6_1 = "tasty:getOrders"
function L7_1()
  local L0_2, L1_2
  L0_2 = L3_1
  return L0_2()
end
L5_1(L6_1, L7_1)
L5_1 = RegisterNetEventOK
L6_1 = "tasty:cancelDelivery"
function L7_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L0_2 = tonumber
  L1_2 = source
  L0_2 = L0_2(L1_2)
  L1_2 = Player
  L2_2 = L0_2
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.state
  L1_2 = L1_2["okokPhone:tasty:orderId"]
  if L1_2 then
    L2_2 = L2_1
    L2_2 = L2_2[L1_2]
    if L2_2 then
      L2_2 = L2_1
      L2_2[L1_2] = nil
    end
  end
  L2_2 = Player
  L3_2 = L0_2
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.state
  L3_2 = L2_2
  L2_2 = L2_2.set
  L4_2 = "okokPhone:tasty:orderId"
  L5_2 = false
  L6_2 = false
  L2_2(L3_2, L4_2, L5_2, L6_2)
end
L5_1(L6_1, L7_1)
L5_1 = RegisterNetEventOK
L6_1 = "tasty:finishOrder"
function L7_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L0_2 = tonumber
  L1_2 = source
  L0_2 = L0_2(L1_2)
  L1_2 = Player
  L2_2 = L0_2
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.state
  L1_2 = L1_2["okokPhone:tasty:orderId"]
  if not L1_2 then
    L2_2 = notifyDI
    L3_2 = L0_2
    L4_2 = {}
    L5_2 = Locales
    L5_2 = L5_2.error
    L4_2.title = L5_2
    L5_2 = Locales
    L5_2 = L5_2.you_are_not_delivering
    L4_2.text = L5_2
    L4_2.duration = 5000
    L4_2.app = "tasty"
    L2_2(L3_2, L4_2)
    return
  end
  L2_2 = notifyDI
  L3_2 = L0_2
  L4_2 = {}
  L5_2 = Locales
  L5_2 = L5_2.delivery_finished
  L4_2.title = L5_2
  L5_2 = Locales
  L5_2 = L5_2.you_have_successfully_finished_delivery
  L4_2.text = L5_2
  L4_2.duration = 5000
  L4_2.app = "tasty"
  L2_2(L3_2, L4_2)
  L2_2 = L2_1
  L2_2 = L2_2[L1_2]
  L2_2 = L2_2.reward
  L3_2 = Utils
  L4_2 = L3_2
  L3_2 = L3_2.addAccountMoney
  L5_2 = Config
  L5_2 = L5_2.Tasty
  L5_2 = L5_2.reward
  L5_2 = L5_2.account
  L6_2 = L2_2
  L7_2 = L0_2
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = notifyDI
  L4_2 = L0_2
  L5_2 = {}
  L5_2.title = "Payment Received"
  L6_2 = "You have received $"
  L7_2 = L2_2
  L8_2 = " for the delivery."
  L6_2 = L6_2 .. L7_2 .. L8_2
  L5_2.text = L6_2
  L5_2.duration = 5000
  L5_2.app = "tasty"
  L3_2(L4_2, L5_2)
  L3_2 = L2_1
  L3_2[L1_2] = nil
  L3_2 = Player
  L4_2 = L0_2
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.state
  L4_2 = L3_2
  L3_2 = L3_2.set
  L5_2 = "okokPhone:tasty:orderId"
  L6_2 = false
  L7_2 = false
  L3_2(L4_2, L5_2, L6_2, L7_2)
end
L5_1(L6_1, L7_1)
L5_1 = AddEventHandler
L6_1 = "onResourceStart"
function L7_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = ResourceName
  if A0_2 ~= L1_2 then
    return
  end
  L1_2 = L4_1
  L1_2()
  L1_2 = SetInterval
  L2_2 = L4_1
  L3_2 = 600000
  L1_2(L2_2, L3_2)
end
L5_1(L6_1, L7_1)
