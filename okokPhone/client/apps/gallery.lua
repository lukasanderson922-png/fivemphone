local L0_1, L1_1, L2_1, L3_1
L0_1 = RegisterNUIServerCallback
L1_1 = "gallery:getMedia"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "gallery:deleteMedia"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "gallery:getAlbums"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "gallery:addToAlbum"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "gallery:createAlbum"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "gallery:removeFromAlbum"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "gallery:deleteAlbum"
L0_1(L1_1)
L0_1 = RegisterNUIServerCallback
L1_1 = "gallery:saveMessageMedia"
L0_1(L1_1)
function L0_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L0_2 = GetEntityCoords
  L1_2 = PlayerPedId
  L1_2, L2_2, L3_2, L4_2, L5_2, L6_2 = L1_2()
  L0_2 = L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2)
  L1_2 = Ok
  L1_2 = L1_2.getClosestPlayer
  L2_2 = L0_2
  L3_2 = 2.0
  L4_2 = false
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  if not L1_2 then
    L2_2 = Wait
    L3_2 = 250
    L2_2(L3_2)
    return
  end
  L2_2 = GetPlayerServerId
  L3_2 = L1_2
  L2_2 = L2_2(L3_2)
  L3_2 = Player
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L3_2 = L3_2.state
  L3_2 = L3_2["okokPhone:name"]
  if not L1_2 or not L3_2 then
    L4_2 = Wait
    L5_2 = 250
    L4_2(L5_2)
    return
  end
  L4_2 = GetPlayerServerId
  L5_2 = L1_2
  L4_2 = L4_2(L5_2)
  L5_2 = Player
  L6_2 = L4_2
  L5_2 = L5_2(L6_2)
  L5_2 = L5_2.state
  L5_2 = L5_2["okokPhone:bluetoothDisabled"]
  if L5_2 then
    return
  end
  L5_2 = L2_2
  L6_2 = L3_2
  return L5_2, L6_2
end
L1_1 = RegisterNuiCallback
L2_1 = "gallery:shareMedia"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = L0_1
  L2_2, L3_2 = L2_2()
  if not L2_2 then
    L4_2 = A1_2
    L5_2 = false
    return L4_2(L5_2)
  end
  L4_2 = triggerServerEvent
  L5_2 = "gallery:shareMedia"
  L6_2 = L2_2
  L7_2 = A0_2
  L4_2(L5_2, L6_2, L7_2)
  L4_2 = A1_2
  L5_2 = L3_2
  L4_2(L5_2)
end
L1_1(L2_1, L3_1)
