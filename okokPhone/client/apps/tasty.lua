local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1
L0_1 = Ok
L0_1 = L0_1.require
L1_1 = "config.apps.tasty"
L0_1 = L0_1(L1_1)
function L1_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = TaskTurnPedToFaceEntity
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = -1
  L2_2(L3_2, L4_2, L5_2)
end
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = StartGpsMultiRoute
  L2_2 = 0
  L3_2 = true
  L4_2 = false
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = AddPointToGpsMultiRoute
  L2_2 = A0_2.x
  L3_2 = A0_2.y
  L4_2 = A0_2.z
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = SetGpsMultiRouteRender
  L2_2 = true
  L1_2(L2_2)
end
function L3_1()
  local L0_2, L1_2
  L0_2 = ClearGpsMultiRoute
  L0_2()
end
L4_1 = nil
L5_1 = {}
function L6_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = setmetatable
  L3_2 = A1_2
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  A0_2.__index = A0_2
  return A1_2
end
L5_1.new = L6_1
function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L2_1
  L2_2 = A0_2.pickCoords
  L1_2(L2_2)
  L1_2 = AddBlipForCoord
  L2_2 = A0_2.pickCoords
  L2_2 = L2_2.x
  L3_2 = A0_2.pickCoords
  L3_2 = L3_2.y
  L4_2 = A0_2.pickCoords
  L4_2 = L4_2.z
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  A0_2.blip = L1_2
  L1_2 = SetBlipSprite
  L2_2 = A0_2.blip
  L3_2 = 1
  L1_2(L2_2, L3_2)
  L1_2 = SetBlipColour
  L2_2 = A0_2.blip
  L3_2 = 5
  L1_2(L2_2, L3_2)
  function L1_2()
    local L0_3, L1_3, L2_3
    L0_3 = Ok
    L0_3 = L0_3.points
    L0_3 = L0_3.new
    L1_3 = {}
    L2_3 = A0_2.dropCoords
    L1_3.coords = L2_3
    L1_3.label = "Ped Spawn"
    L1_3.distance = 50
    function L2_3(A0_4)
      local L1_4, L2_4, L3_4, L4_4, L5_4, L6_4, L7_4, L8_4, L9_4, L10_4
      L1_4 = joaat
      L2_4 = L0_1.ped_models
      L3_4 = math
      L3_4 = L3_4.random
      L4_4 = L0_1.ped_models
      L4_4 = #L4_4
      L3_4 = L3_4(L4_4)
      L2_4 = L2_4[L3_4]
      L1_4 = L1_4(L2_4)
      L2_4 = Ok
      L2_4 = L2_4.requestModel
      L3_4 = L1_4
      L2_4(L3_4)
      L2_4 = CreatePed
      L3_4 = 1
      L4_4 = L1_4
      L5_4 = A0_2.dropCoords
      L5_4 = L5_4.x
      L6_4 = A0_2.dropCoords
      L6_4 = L6_4.y
      L7_4 = A0_2.dropCoords
      L7_4 = L7_4.z
      L8_4 = 0
      L9_4 = false
      L10_4 = true
      L2_4 = L2_4(L3_4, L4_4, L5_4, L6_4, L7_4, L8_4, L9_4, L10_4)
      A0_2.ped = L2_4
      L2_4 = PlaceObjectOnGroundProperly
      L3_4 = A0_2.ped
      L2_4(L3_4)
      L2_4 = SetBlockingOfNonTemporaryEvents
      L3_4 = A0_2.ped
      L4_4 = true
      L2_4(L3_4, L4_4)
      L2_4 = CreateThread
      function L3_4()
        local L0_5, L1_5, L2_5
        while true do
          L0_5 = A0_2.ped
          if not L0_5 then
            break
          end
          L0_5 = DoesEntityExist
          L1_5 = A0_2.ped
          L0_5 = L0_5(L1_5)
          if not L0_5 then
            break
          end
          L0_5 = L1_1
          L1_5 = A0_2.ped
          L2_5 = PlayerPedId
          L2_5 = L2_5()
          L0_5(L1_5, L2_5)
          L0_5 = Wait
          L1_5 = 1000
          L0_5(L1_5)
        end
      end
      L2_4(L3_4)
      L3_4 = A0_4
      L2_4 = A0_4.remove
      L2_4(L3_4)
    end
    L1_3.onEnter = L2_3
    L1_3.debug = true
    L0_3 = L0_3(L1_3)
    A0_2.pedSpawnPoint = L0_3
    L0_3 = Ok
    L0_3 = L0_3.points
    L0_3 = L0_3.new
    L1_3 = {}
    L2_3 = A0_2.dropCoords
    L1_3.coords = L2_3
    L1_3.label = "Dropoff"
    L1_3.distance = 1
    function L2_3(A0_4)
      local L1_4, L2_4, L3_4
      L1_4 = L3_1
      L1_4()
      L1_4 = fetchNUI
      L2_4 = "tasty:droppedOrder"
      L1_4(L2_4)
      L1_4 = triggerServerEvent
      L2_4 = "tasty:finishOrder"
      L1_4(L2_4)
      L1_4 = Wait
      L2_4 = 1000
      L1_4(L2_4)
      L1_4 = RemoveBlip
      L2_4 = A0_2.blip
      L1_4(L2_4)
      L1_4 = SetBlockingOfNonTemporaryEvents
      L2_4 = A0_2.ped
      L3_4 = true
      L1_4(L2_4, L3_4)
      L1_4 = SetTimeout
      L2_4 = 3000
      function L3_4()
        local L0_5, L1_5
        L0_5 = DoesEntityExist
        L1_5 = A0_2.ped
        L0_5 = L0_5(L1_5)
        if L0_5 then
          L0_5 = DeletePed
          L1_5 = A0_2.ped
          L0_5(L1_5)
        end
      end
      L1_4(L2_4, L3_4)
      L2_4 = A0_4
      L1_4 = A0_4.remove
      L1_4(L2_4)
      L1_4 = nil
      L4_1 = L1_4
    end
    L1_3.onEnter = L2_3
    L1_3.debug = true
    L0_3 = L0_3(L1_3)
    A0_2.dropPoint = L0_3
  end
  L2_2 = Ok
  L2_2 = L2_2.points
  L2_2 = L2_2.new
  L3_2 = {}
  L4_2 = A0_2.pickCoords
  L3_2.coords = L4_2
  L3_2.label = "Ped Spawn"
  L3_2.distance = 50
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3
    L1_3 = joaat
    L2_3 = L0_1.ped_models
    L3_3 = math
    L3_3 = L3_3.random
    L4_3 = L0_1.ped_models
    L4_3 = #L4_3
    L3_3 = L3_3(L4_3)
    L2_3 = L2_3[L3_3]
    L1_3 = L1_3(L2_3)
    L2_3 = Ok
    L2_3 = L2_3.requestModel
    L3_3 = L1_3
    L2_3(L3_3)
    L2_3 = CreatePed
    L3_3 = 1
    L4_3 = L1_3
    L5_3 = A0_2.pickCoords
    L5_3 = L5_3.x
    L6_3 = A0_2.pickCoords
    L6_3 = L6_3.y
    L7_3 = A0_2.pickCoords
    L7_3 = L7_3.z
    L8_3 = 0
    L9_3 = false
    L10_3 = true
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3)
    A0_2.ped = L2_3
    L2_3 = PlaceObjectOnGroundProperly
    L3_3 = A0_2.ped
    L2_3(L3_3)
    L2_3 = SetBlockingOfNonTemporaryEvents
    L3_3 = A0_2.ped
    L4_3 = true
    L2_3(L3_3, L4_3)
    L2_3 = Ok
    L2_3 = L2_3.requestModel
    L3_3 = 936464539
    L2_3(L3_3)
    L2_3 = CreateObject
    L3_3 = 936464539
    L4_3 = A0_2.pickCoords
    L4_3 = L4_3.x
    L5_3 = A0_2.pickCoords
    L5_3 = L5_3.y
    L6_3 = A0_2.pickCoords
    L6_3 = L6_3.z
    L7_3 = true
    L8_3 = true
    L9_3 = true
    L2_3 = L2_3(L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3)
    L3_3 = AttachEntityToEntity
    L4_3 = L2_3
    L5_3 = A0_2.ped
    L6_3 = GetPedBoneIndex
    L7_3 = A0_2.ped
    L8_3 = 57005
    L6_3 = L6_3(L7_3, L8_3)
    L7_3 = 0.38
    L8_3 = 0.0
    L9_3 = -0.03
    L10_3 = 0.0017365
    L11_3 = -79.9999997
    L12_3 = 110.0651988
    L13_3 = true
    L14_3 = true
    L15_3 = false
    L16_3 = true
    L17_3 = 1
    L18_3 = true
    L3_3(L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3, L14_3, L15_3, L16_3, L17_3, L18_3)
    L3_3 = CreateThread
    function L4_3()
      local L0_4, L1_4, L2_4
      while true do
        L0_4 = A0_2.ped
        if not L0_4 then
          break
        end
        L0_4 = DoesEntityExist
        L1_4 = A0_2.ped
        L0_4 = L0_4(L1_4)
        if not L0_4 then
          break
        end
        L0_4 = L1_1
        L1_4 = A0_2.ped
        L2_4 = PlayerPedId
        L2_4 = L2_4()
        L0_4(L1_4, L2_4)
        L0_4 = Wait
        L1_4 = 300
        L0_4(L1_4)
      end
      L0_4 = DoesEntityExist
      L1_4 = L2_3
      L0_4 = L0_4(L1_4)
      if L0_4 then
        L0_4 = DeleteObject
        L1_4 = L2_3
        L0_4(L1_4)
      end
    end
    L3_3(L4_3)
    L4_3 = A0_3
    L3_3 = A0_3.remove
    L3_3(L4_3)
  end
  L3_2.onEnter = L4_2
  L3_2.debug = true
  L2_2 = L2_2(L3_2)
  A0_2.pedSpawnPoint = L2_2
  L2_2 = Ok
  L2_2 = L2_2.points
  L2_2 = L2_2.new
  L3_2 = {}
  L4_2 = A0_2.pickCoords
  L3_2.coords = L4_2
  L3_2.label = "Pickup"
  L3_2.distance = 2
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3
    L1_3 = "%s:%s"
    L2_3 = L1_3
    L1_3 = L1_3.format
    L3_3 = GetClockHours
    L3_3 = L3_3()
    L4_3 = GetClockMinutes
    L4_3 = L4_3()
    L1_3 = L1_3(L2_3, L3_3, L4_3)
    A0_2.pickTime = L1_3
    L1_3 = fetchNUI
    L2_3 = "tasty:pickedOrder"
    L3_3 = A0_2.pickTime
    L1_3(L2_3, L3_3)
    L1_3 = L3_1
    L1_3()
    L1_3 = L2_1
    L2_3 = A0_2.dropCoords
    L1_3(L2_3)
    L1_3 = SetBlockingOfNonTemporaryEvents
    L2_3 = A0_2.ped
    L3_3 = false
    L1_3(L2_3, L3_3)
    L1_3 = SetTimeout
    L2_3 = 3000
    function L3_3()
      local L0_4, L1_4
      L0_4 = DeletePed
      L1_4 = A0_2.ped
      L0_4(L1_4)
    end
    L1_3(L2_3, L3_3)
    L1_3 = RemoveBlip
    L2_3 = A0_2.blip
    L1_3(L2_3)
    L1_3 = AddBlipForCoord
    L2_3 = A0_2.dropCoords
    L2_3 = L2_3.x
    L3_3 = A0_2.dropCoords
    L3_3 = L3_3.y
    L4_3 = A0_2.dropCoords
    L4_3 = L4_3.z
    L1_3 = L1_3(L2_3, L3_3, L4_3)
    A0_2.blip = L1_3
    L1_3 = SetBlipSprite
    L2_3 = A0_2.blip
    L3_3 = 1
    L1_3(L2_3, L3_3)
    L1_3 = SetBlipColour
    L2_3 = A0_2.blip
    L3_3 = 5
    L1_3(L2_3, L3_3)
    L1_3 = notifyDI
    L2_3 = {}
    L2_3.app = "tasty"
    L3_3 = Locales
    L3_3 = L3_3.update
    L2_3.title = L3_3
    L3_3 = Locales
    L3_3 = L3_3.route_set_to_dropoff
    L2_3.text = L3_3
    L2_3.duration = 3000
    L1_3(L2_3)
    L1_3 = L1_2
    L1_3()
    L2_3 = A0_3
    L1_3 = A0_3.remove
    L1_3(L2_3)
  end
  L3_2.onEnter = L4_2
  L3_2.debug = true
  L2_2 = L2_2(L3_2)
  A0_2.pickPoint = L2_2
  L2_2 = notifyDI
  L3_2 = {}
  L3_2.app = "tasty"
  L4_2 = Locales
  L4_2 = L4_2.update
  L3_2.title = L4_2
  L4_2 = Locales
  L4_2 = L4_2.route_set_to_pickup
  L3_2.text = L4_2
  L3_2.duration = 3000
  L2_2(L3_2)
end
L5_1.start = L6_1
function L6_1(A0_2)
  local L1_2, L2_2
  L1_2 = L3_1
  L1_2()
  L1_2 = A0_2.pickPoint
  if L1_2 then
    L1_2 = A0_2.pickPoint
    L2_2 = L1_2
    L1_2 = L1_2.remove
    L1_2(L2_2)
  end
  L1_2 = A0_2.dropPoint
  if L1_2 then
    L1_2 = A0_2.dropPoint
    L2_2 = L1_2
    L1_2 = L1_2.remove
    L1_2(L2_2)
  end
  L1_2 = A0_2.pedSpawnPoint
  if L1_2 then
    L1_2 = A0_2.pedSpawnPoint
    L2_2 = L1_2
    L1_2 = L1_2.remove
    L1_2(L2_2)
  end
  L1_2 = A0_2.ped
  if L1_2 then
    L1_2 = DeletePed
    L2_2 = A0_2.ped
    L1_2(L2_2)
  end
  L1_2 = A0_2.blip
  if L1_2 then
    L1_2 = RemoveBlip
    L2_2 = A0_2.blip
    L1_2(L2_2)
  end
  L1_2 = nil
  L4_1 = L1_2
end
L5_1.cancel = L6_1
L6_1 = RegisterNuiCallback
L7_1 = "tasty:isDelivering"
function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L4_1
  if not L2_2 then
    L2_2 = A1_2
    L3_2 = false
    return L2_2(L3_2)
  end
  L2_2 = A1_2
  L3_2 = {}
  L4_2 = L4_1.startTime
  L3_2.startTime = L4_2
  L4_2 = L4_1.pickTime
  L3_2.pickTime = L4_2
  L4_2 = L4_1.pickTime
  L3_2.pickedTime = L4_2
  L2_2(L3_2)
end
L6_1(L7_1, L8_1)
L6_1 = RegisterNuiCallback
L7_1 = "tasty:cancelDelivery"
function L8_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = L4_1
  if not L2_2 then
    L2_2 = A1_2
    L3_2 = false
    return L2_2(L3_2)
  end
  L2_2 = L4_1
  L3_2 = L2_2
  L2_2 = L2_2.cancel
  L2_2(L3_2)
  L2_2 = triggerServerEvent
  L3_2 = "tasty:cancelDelivery"
  L2_2(L3_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L6_1(L7_1, L8_1)
L6_1 = RegisterNuiCallback
L7_1 = "tasty:startDelivery"
function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = triggerServerCallback
  L3_2 = "tasty:selectOrder"
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = A1_2
    L4_2 = false
    return L3_2(L4_2)
  end
  L3_2 = A1_2
  L4_2 = {}
  L5_2 = L2_2.id
  L4_2.id = L5_2
  L5_2 = L2_2.pickLabel
  L4_2.pickLabel = L5_2
  L5_2 = L2_2.dropLabel
  L4_2.dropLabel = L5_2
  L5_2 = L2_2.reward
  L4_2.reward = L5_2
  L5_2 = {}
  L6_2 = L2_2.pickCoords
  L6_2 = L6_2.x
  L5_2.x = L6_2
  L6_2 = L2_2.pickCoords
  L6_2 = L6_2.y
  L5_2.y = L6_2
  L6_2 = L2_2.pickCoords
  L6_2 = L6_2.z
  L5_2.z = L6_2
  L4_2.pickCoords = L5_2
  L5_2 = {}
  L6_2 = L2_2.dropCoords
  L6_2 = L6_2.x
  L5_2.x = L6_2
  L6_2 = L2_2.dropCoords
  L6_2 = L6_2.y
  L5_2.y = L6_2
  L6_2 = L2_2.dropCoords
  L6_2 = L6_2.z
  L5_2.z = L6_2
  L4_2.dropCoords = L5_2
  L3_2(L4_2)
  L3_2 = L5_1
  L4_2 = L3_2
  L3_2 = L3_2.new
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_1 = L3_2
  L3_2 = L4_1
  L4_2 = L3_2
  L3_2 = L3_2.start
  L3_2(L4_2)
end
L6_1(L7_1, L8_1)
L6_1 = RegisterNUIServerCallback
L7_1 = "tasty:getOrders"
L6_1(L7_1)
L6_1 = RegisterNetEventOK
L7_1 = "tasty:newOrders"
function L8_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = fetchNUI
  L2_2 = "tasty:newOrders"
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
end
L6_1(L7_1, L8_1)
L6_1 = AddEventHandler
L7_1 = "onResourceStart"
function L8_1(A0_2)
  local L1_2
  L1_2 = GetCurrentResourceName
  L1_2 = L1_2()
  if A0_2 == L1_2 then
    L1_2 = L3_1
    L1_2()
  end
end
L6_1(L7_1, L8_1)
L6_1 = AddEventHandler
L7_1 = "okokPhone:client:deadStateUpdate"
function L8_1(A0_2)
  local L1_2, L2_2
  if A0_2 then
    L1_2 = L4_1
    if L1_2 then
      L1_2 = fetchNUI
      L2_2 = "tasty:deliveryCancelled"
      L1_2(L2_2)
      L1_2 = L4_1
      L2_2 = L1_2
      L1_2 = L1_2.cancel
      L1_2(L2_2)
    end
  end
end
L6_1(L7_1, L8_1)
