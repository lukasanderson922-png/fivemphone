local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1
L0_1 = GetPlayerFromServerId
L1_1 = GetPlayerPed
L2_1 = GetEntityCoords
L3_1 = GetPlayerServerId
L4_1 = pairs
L5_1 = L3_1
L6_1 = PlayerId
L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1 = L6_1()
L5_1 = L5_1(L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1)
L6_1 = "okok:music:%s"
L7_1 = L6_1
L6_1 = L6_1.format
L8_1 = L5_1
L6_1 = L6_1(L7_1, L8_1)
L7_1 = 0.5
L8_1 = exports
L8_1 = L8_1.xsound
L9_1 = {}
function L10_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  if A1_2 then
    L2_2 = Player
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    L2_2 = L2_2.state
    L3_2 = L2_2
    L2_2 = L2_2.set
    L4_2 = "okokphone:music:song"
    L5_2 = A0_2
    L6_2 = true
    L2_2(L3_2, L4_2, L5_2, L6_2)
  else
    L2_2 = LocalPlayer
    L2_2 = L2_2.state
    L3_2 = L2_2
    L2_2 = L2_2.set
    L4_2 = "okokphone:music:song"
    L5_2 = A0_2
    L6_2 = true
    L2_2(L3_2, L4_2, L5_2, L6_2)
  end
end
function L11_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  if A1_2 then
    L2_2 = Player
    L3_2 = A1_2
    L2_2 = L2_2(L3_2)
    L2_2 = L2_2.state
    L3_2 = L2_2
    L2_2 = L2_2.set
    L4_2 = "okokphone:music:status"
    L5_2 = A0_2
    L6_2 = true
    L2_2(L3_2, L4_2, L5_2, L6_2)
  else
    L2_2 = LocalPlayer
    L2_2 = L2_2.state
    L3_2 = L2_2
    L2_2 = L2_2.set
    L4_2 = "okokphone:music:status"
    L5_2 = A0_2
    L6_2 = true
    L2_2(L3_2, L4_2, L5_2, L6_2)
  end
end
L12_1 = {}
L13_1 = {}
L12_1.queue = L13_1
function L13_1(A0_2, A1_2)
  A0_2.queue = A1_2
end
L12_1.updateQueue = L13_1
function L13_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = A0_2.queue
  L1_2 = L1_2[1]
  if not L1_2 then
    L2_2 = L10_1
    L3_2 = nil
    L2_2(L3_2)
    L2_2 = L11_1
    L3_2 = false
    L2_2(L3_2)
    L2_2 = fetchNUI
    L3_2 = "music:end"
    L2_2(L3_2)
    return
  end
  L2_2 = table
  L2_2 = L2_2.remove
  L3_2 = A0_2.queue
  L4_2 = 1
  L2_2(L3_2, L4_2)
  L2_2 = L10_1
  L3_2 = L1_2
  L4_2 = L5_1
  L2_2(L3_2, L4_2)
end
L12_1.playNextSong = L13_1
function L13_1(A0_2, A1_2, A2_2, A3_2, A4_2)
  local L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L5_2 = L8_1
  L6_2 = L5_2
  L5_2 = L5_2.PlayUrlPos
  L7_2 = A1_2
  L8_2 = A2_2
  L9_2 = A3_2
  L10_2 = A4_2
  L11_2 = {}
  L12_2 = L6_1
  if A1_2 == L12_2 then
    function L12_2()
      local L0_3, L1_3
      L0_3 = L12_1
      L1_3 = L0_3
      L0_3 = L0_3.playNextSong
      L0_3(L1_3)
    end
    if L12_2 then
      goto lbl_16
    end
  end
  L12_2 = nil
  ::lbl_16::
  L11_2.onPlayEnd = L12_2
  L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
end
L12_1.playUrlPos = L13_1
L13_1 = RegisterNuiCallback
L14_1 = "music:getVolume"
function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = GetResourceKvpFloat
  L3_2 = "okokPhone:music:setVolume"
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L2_2 = 0.5
  end
  L3_2 = LocalPlayer
  L3_2 = L3_2.state
  L4_2 = L3_2
  L3_2 = L3_2.set
  L5_2 = "okokPhone:music:setVolume"
  L6_2 = L2_2
  L7_2 = true
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L7_1 = L2_2
  L3_2 = A1_2
  L4_2 = L2_2
  L3_2(L4_2)
end
L13_1(L14_1, L15_1)
L13_1 = RegisterNuiCallback
L14_1 = "music:updateVolume"
function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = LocalPlayer
  L2_2 = L2_2.state
  L3_2 = L2_2
  L2_2 = L2_2.set
  L4_2 = "okokPhone:music:setVolume"
  L5_2 = A0_2
  L6_2 = true
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = SetResourceKvpFloat
  L3_2 = "okokPhone:music:setVolume"
  L4_2 = A0_2
  L2_2(L3_2, L4_2)
  L7_1 = A0_2
  L2_2 = L8_1
  L3_2 = L2_2
  L2_2 = L2_2.soundExists
  L4_2 = L6_1
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = L8_1
    L3_2 = L2_2
    L2_2 = L2_2.setVolumeMax
    L4_2 = L6_1
    L5_2 = A0_2
    L2_2(L3_2, L4_2, L5_2)
  end
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L13_1(L14_1, L15_1)
L13_1 = RegisterNuiCallback
L14_1 = "music:play"
function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = PlayerPedId
  L2_2 = L2_2()
  L3_2 = L2_1
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L5_2 = L5_1
  L4_2 = L9_1
  L6_2 = {}
  L6_2.ped = L2_2
  L6_2.url = A0_2
  L7_2 = L6_1
  L6_2.key = L7_2
  L4_2[L5_2] = L6_2
  L4_2 = L12_1
  L5_2 = L4_2
  L4_2 = L4_2.playUrlPos
  L6_2 = L6_1
  L7_2 = A0_2
  L8_2 = L7_1
  L9_2 = L3_2
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L4_2 = L11_1
  L5_2 = true
  L4_2(L5_2)
  L4_2 = L10_1
  L5_2 = A0_2
  L4_2(L5_2)
  L4_2 = okPrint
  L5_2 = "playing song"
  L6_2 = A0_2
  L4_2(L5_2, L6_2)
  L4_2 = A1_2
  L5_2 = true
  L4_2(L5_2)
end
L13_1(L14_1, L15_1)
L13_1 = RegisterNuiCallback
L14_1 = "music:stop"
function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = L8_1
  L3_2 = L2_2
  L2_2 = L2_2.Destroy
  L4_2 = L6_1
  L2_2(L3_2, L4_2)
  L3_2 = L5_1
  L2_2 = L9_1
  L2_2[L3_2] = nil
  L2_2 = LocalPlayer
  L2_2 = L2_2.state
  L3_2 = L2_2
  L2_2 = L2_2.set
  L4_2 = "okokphone:music:song"
  L5_2 = nil
  L6_2 = true
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = okPrint
  L3_2 = "stopping song"
  L2_2(L3_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L13_1(L14_1, L15_1)
L13_1 = RegisterNuiCallback
L14_1 = "music:toggle"
function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L8_1
  L3_2 = L2_2
  L2_2 = L2_2.soundExists
  L4_2 = L6_1
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L2_2 = L8_1
    L3_2 = L2_2
    L2_2 = L2_2.isPaused
    L4_2 = L6_1
    L2_2 = L2_2(L3_2, L4_2)
    if L2_2 then
      L2_2 = L8_1
      L3_2 = L2_2
      L2_2 = L2_2.Resume
      L4_2 = L6_1
      L2_2(L3_2, L4_2)
      L2_2 = L11_1
      L3_2 = true
      L2_2(L3_2)
      L2_2 = A1_2
      L3_2 = "resumed"
      L2_2(L3_2)
    else
      L2_2 = L8_1
      L3_2 = L2_2
      L2_2 = L2_2.Pause
      L4_2 = L6_1
      L2_2(L3_2, L4_2)
      L2_2 = L11_1
      L3_2 = false
      L2_2(L3_2)
      L2_2 = A1_2
      L3_2 = "paused"
      L2_2(L3_2)
    end
  else
    L2_2 = A1_2
    L3_2 = false
    L2_2(L3_2)
  end
end
L13_1(L14_1, L15_1)
L13_1 = RegisterNuiCallback
L14_1 = "setUserPreferences"
function L15_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = A0_2.privacy
  L2_2 = true == L2_2
  L3_2 = LocalPlayer
  L3_2 = L3_2.state
  L4_2 = L3_2
  L3_2 = L3_2.set
  L5_2 = "okokPhone:streamerMode"
  L6_2 = L2_2
  L7_2 = true
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = A1_2
  L4_2 = true
  L3_2(L4_2)
  if L2_2 then
    L3_2 = L4_1
    L4_2 = L9_1
    L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
    for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
      L9_2 = L8_1
      L10_2 = L9_2
      L9_2 = L9_2.soundExists
      L11_2 = L8_2.key
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 then
        L9_2 = L8_1
        L10_2 = L9_2
        L9_2 = L9_2.Destroy
        L11_2 = L8_2.key
        L9_2(L10_2, L11_2)
      end
    end
  end
end
L13_1(L14_1, L15_1)
L13_1 = AddEventHandler
L14_1 = "onResourceStop"
function L15_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = GetCurrentResourceName
  L1_2 = L1_2()
  if A0_2 == L1_2 then
    L1_2 = L10_1
    L2_2 = nil
    L1_2(L2_2)
    L1_2 = L8_1
    L2_2 = L1_2
    L1_2 = L1_2.Destroy
    L3_2 = L6_1
    L1_2(L2_2, L3_2)
    L1_2 = L4_1
    L2_2 = L9_1
    L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
    for L5_2 in L1_2, L2_2, L3_2, L4_2 do
      L6_2 = L8_1
      L7_2 = L6_2
      L6_2 = L6_2.Destroy
      L8_2 = "okok:music:%s"
      L9_2 = L8_2
      L8_2 = L8_2.format
      L10_2 = L5_2
      L8_2, L9_2, L10_2 = L8_2(L9_2, L10_2)
      L6_2(L7_2, L8_2, L9_2, L10_2)
    end
  end
end
L13_1(L14_1, L15_1)
L13_1 = AddEventHandler
L14_1 = "onResourceStart"
function L15_1(A0_2)
  local L1_2, L2_2
  L1_2 = GetCurrentResourceName
  L1_2 = L1_2()
  if A0_2 == L1_2 then
    L1_2 = L10_1
    L2_2 = nil
    L1_2(L2_2)
  end
end
L13_1(L14_1, L15_1)
L13_1 = GetResourceState
L14_1 = "xsound"
L13_1 = L13_1(L14_1)
if "started" ~= L13_1 then
  L13_1 = Ok
  L13_1 = L13_1.print
  L13_1 = L13_1.error
  L14_1 = "xsound is not started, music app will not work"
  L13_1(L14_1)
  return
end
L13_1 = SetInterval
function L14_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L0_2 = LocalPlayer
  L0_2 = L0_2.state
  L0_2 = L0_2["okokPhone:streamerMode"]
  if L0_2 then
    return
  end
  L0_2 = L4_1
  L1_2 = L9_1
  L0_2, L1_2, L2_2, L3_2 = L0_2(L1_2)
  for L4_2, L5_2 in L0_2, L1_2, L2_2, L3_2 do
    L6_2 = L0_1
    L7_2 = L4_2
    L6_2 = L6_2(L7_2)
    L7_2 = L1_1
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    L8_2 = GetVehiclePedIsIn
    L9_2 = L7_2
    L10_2 = false
    L8_2 = L8_2(L9_2, L10_2)
    if -1 == L6_2 then
      L9_2 = L8_1
      L10_2 = L9_2
      L9_2 = L9_2.soundExists
      L11_2 = L5_2.key
      L9_2 = L9_2(L10_2, L11_2)
      if L9_2 then
        L9_2 = L8_1
        L10_2 = L9_2
        L9_2 = L9_2.Destroy
        L11_2 = L5_2.key
        L9_2(L10_2, L11_2)
        L9_2 = L9_1
        L9_2[L4_2] = nil
      end
    else
      L9_2 = Cache
      L9_2 = L9_2.vehicle
      if L8_2 == L9_2 then
        L9_2 = L8_1
        L10_2 = L9_2
        L9_2 = L9_2.isDynamic
        L11_2 = L5_2.key
        L9_2 = L9_2(L10_2, L11_2)
        if L9_2 then
          L9_2 = L8_1
          L10_2 = L9_2
          L9_2 = L9_2.setSoundDynamic
          L11_2 = L5_2.key
          L12_2 = false
          L9_2(L10_2, L11_2, L12_2)
        end
      else
        L9_2 = L8_1
        L10_2 = L9_2
        L9_2 = L9_2.isDynamic
        L11_2 = L5_2.key
        L9_2 = L9_2(L10_2, L11_2)
        if not L9_2 then
          L9_2 = Cache
          L9_2 = L9_2.vehicle
          if L8_2 ~= L9_2 then
            L9_2 = L8_1
            L10_2 = L9_2
            L9_2 = L9_2.setSoundDynamic
            L11_2 = L5_2.key
            L12_2 = true
            L9_2(L10_2, L11_2, L12_2)
        end
        else
          L9_2 = L8_1
          L10_2 = L9_2
          L9_2 = L9_2.soundExists
          L11_2 = L5_2.key
          L9_2 = L9_2(L10_2, L11_2)
          if L9_2 then
            L9_2 = L2_1
            L10_2 = L7_2
            L9_2 = L9_2(L10_2)
            L10_2 = L8_1
            L11_2 = L10_2
            L10_2 = L10_2.Position
            L12_2 = L5_2.key
            L13_2 = L9_2
            L10_2(L11_2, L12_2, L13_2)
          end
        end
      end
    end
  end
  L0_2 = IsPedInAnyVehicle
  L1_2 = PlayerPedId
  L1_2 = L1_2()
  L2_2 = false
  L0_2 = L0_2(L1_2, L2_2)
  if not L0_2 then
    L0_2 = Wait
    L1_2 = 500
    return L0_2(L1_2)
  end
end
L13_1(L14_1)
L13_1 = SetInterval
function L14_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = L5_1
  L0_2 = L9_1
  L0_2 = L0_2[L1_2]
  if not L0_2 then
    return
  end
  L0_2 = hasPhone
  L0_2 = L0_2()
  if L0_2 then
    return
  end
  L0_2 = L8_1
  L1_2 = L0_2
  L0_2 = L0_2.soundExists
  L2_2 = L6_1
  L0_2 = L0_2(L1_2, L2_2)
  if not L0_2 then
    return
  end
  L1_2 = L8_1
  L2_2 = L1_2
  L1_2 = L1_2.Pause
  L3_2 = L6_1
  L1_2(L2_2, L3_2)
  L2_2 = L5_1
  L1_2 = L9_1
  L1_2 = L1_2[L2_2]
  L1_2.status = false
  L1_2 = LocalPlayer
  L1_2 = L1_2.state
  L2_2 = L1_2
  L1_2 = L1_2.set
  L3_2 = "okokphone:music:status"
  L4_2 = false
  L5_2 = true
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = fetchNUI
  L2_2 = "music:pauseStatus"
  L1_2(L2_2)
end
L15_1 = 1000
L13_1(L14_1, L15_1)
L13_1 = AddStateBagChangeHandler
L14_1 = "okokPhone:music:setVolume"
L15_1 = nil
function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = LocalPlayer
  L3_2 = L3_2.state
  L3_2 = L3_2["okokPhone:streamerMode"]
  if L3_2 then
    return
  end
  L3_2 = GetPlayerFromStateBagName
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L3_1
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_18
    end
  end
  L4_2 = nil
  ::lbl_18::
  if L4_2 then
    L5_2 = L5_1
    if L4_2 ~= L5_2 then
      goto lbl_24
    end
  end
  do return end
  ::lbl_24::
  L5_2 = "okok:music:%s"
  L6_2 = L5_2
  L5_2 = L5_2.format
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L8_1
  L7_2 = L6_2
  L6_2 = L6_2.soundExists
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    L6_2 = L8_1
    L7_2 = L6_2
    L6_2 = L6_2.setVolumeMax
    L8_2 = L5_2
    L9_2 = A2_2
    L6_2(L7_2, L8_2, L9_2)
  end
end
L13_1(L14_1, L15_1, L16_1)
L13_1 = AddStateBagChangeHandler
L14_1 = "okokphone:music:song"
L15_1 = nil
function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = LocalPlayer
  L3_2 = L3_2.state
  L3_2 = L3_2["okokPhone:streamerMode"]
  if L3_2 then
    return
  end
  L3_2 = GetPlayerFromStateBagName
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L3_1
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_18
    end
  end
  L4_2 = nil
  ::lbl_18::
  if not L4_2 then
    return
  end
  L5_2 = "okok:music:%s"
  L6_2 = L5_2
  L5_2 = L5_2.format
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  if not A2_2 then
    L6_2 = L9_1
    L6_2[L4_2] = nil
    L6_2 = L8_1
    L7_2 = L6_2
    L6_2 = L6_2.soundExists
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    if L6_2 then
      L6_2 = L8_1
      L7_2 = L6_2
      L6_2 = L6_2.Destroy
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
    end
  else
    L6_2 = L1_1
    L7_2 = L3_2
    L6_2 = L6_2(L7_2)
    L7_2 = L2_1
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    L8_2 = L12_1
    L9_2 = L8_2
    L8_2 = L8_2.playUrlPos
    L10_2 = L5_2
    L11_2 = A2_2
    L12_2 = L7_1
    L13_2 = L7_2
    L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
    L8_2 = L9_1
    L9_2 = {}
    L9_2.ped = L6_2
    L9_2.url = A2_2
    L9_2.key = L5_2
    L8_2[L4_2] = L9_2
  end
end
L13_1(L14_1, L15_1, L16_1)
L13_1 = AddStateBagChangeHandler
L14_1 = "okokphone:music:status"
L15_1 = nil
function L16_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = LocalPlayer
  L3_2 = L3_2.state
  L3_2 = L3_2["okokPhone:streamerMode"]
  if L3_2 then
    return
  end
  L3_2 = GetPlayerFromStateBagName
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  if L3_2 then
    L4_2 = L3_1
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_18
    end
  end
  L4_2 = nil
  ::lbl_18::
  if not L4_2 then
    return
  end
  L5_2 = "okok:music:%s"
  L6_2 = L5_2
  L5_2 = L5_2.format
  L7_2 = L4_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L8_1
  L7_2 = L6_2
  L6_2 = L6_2.soundExists
  L8_2 = L5_2
  L6_2 = L6_2(L7_2, L8_2)
  if L6_2 then
    if A2_2 then
      L6_2 = L8_1
      L7_2 = L6_2
      L6_2 = L6_2.Resume
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
    else
      L6_2 = L8_1
      L7_2 = L6_2
      L6_2 = L6_2.Pause
      L8_2 = L5_2
      L6_2(L7_2, L8_2)
    end
  end
end
L13_1(L14_1, L15_1, L16_1)
