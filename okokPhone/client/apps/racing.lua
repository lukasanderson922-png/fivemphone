local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1, L31_1, L32_1, L33_1, L34_1, L35_1, L36_1, L37_1, L38_1, L39_1, L40_1, L41_1, L42_1, L43_1, L44_1, L45_1, L46_1, L47_1, L48_1, L49_1, L50_1, L51_1
L0_1 = Ok
L0_1 = L0_1.require
L1_1 = "config.apps.racing"
L0_1 = L0_1(L1_1)
L1_1 = GetLabelText
L2_1 = setmetatable
L3_1 = {}
L4_1 = {}
function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = rawset
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = L1_1
  L6_2 = A1_2
  L5_2, L6_2 = L5_2(L6_2)
  L2_2(L3_2, L4_2, L5_2, L6_2)
  L2_2 = A0_2[A1_2]
  return L2_2
end
L4_1.__index = L5_1
L2_1 = L2_1(L3_1, L4_1)
cachedZones = L2_1
L2_1 = ipairs
L3_1 = DisablePlayerFiring
L4_1 = GetActivePlayers
L5_1 = GetPlayerPed
L6_1 = pairs
L7_1 = GetGameTimer
L8_1 = PlayerPedId
L9_1 = CreateCheckpoint
L10_1 = DisableControlAction
L11_1 = IsDisabledControlJustPressed
L12_1 = DrawScaleformMovieFullscreen
L13_1 = Wait
L14_1 = HasScaleformMovieLoaded
L15_1 = SetTextFont
L16_1 = SetTextProportional
L17_1 = SetTextScale
L18_1 = SetTextColour
L19_1 = SetTextDropShadow
L20_1 = SetTextEdge
L21_1 = SetTextOutline
L22_1 = SetTextEntry
L23_1 = AddTextComponentString
L24_1 = DrawText
L25_1 = GetVehiclePedIsIn
L26_1 = SetEntityNoCollisionEntity
L27_1 = 10
L28_1 = 10.0
L29_1 = L0_1.route_creator
L29_1 = L29_1.controls
L30_1 = false
L31_1 = {}
function L32_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2
  L0_2 = PlaySoundFrontend
  L1_2 = -1
  L2_2 = "SELECT"
  L3_2 = "HUD_FRONTEND_DEFAULT_SOUNDSET"
  L4_2 = true
  L0_2(L1_2, L2_2, L3_2, L4_2)
end
L31_1.select = L32_1
function L32_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2
  L0_2 = PlaySoundFrontend
  L1_2 = -1
  L2_2 = "BACK"
  L3_2 = "HUD_FRONTEND_DEFAULT_SOUNDSET"
  L4_2 = true
  L0_2(L1_2, L2_2, L3_2, L4_2)
end
L31_1.back = L32_1
function L32_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2
  L0_2 = PlaySoundFrontend
  L1_2 = -1
  L2_2 = "CHECKPOINT_NORMAL"
  L3_2 = "HUD_MINI_GAME_SOUNDSET"
  L4_2 = true
  L0_2(L1_2, L2_2, L3_2, L4_2)
end
L31_1.checkpoint = L32_1
function L32_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2
  L0_2 = PlaySoundFrontend
  L1_2 = -1
  L2_2 = "3_2_1"
  L3_2 = "HUD_MINI_GAME_SOUNDSET"
  L4_2 = true
  L0_2(L1_2, L2_2, L3_2, L4_2)
end
L31_1.countdown = L32_1
function L32_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2
  L0_2 = PlaySoundFrontend
  L1_2 = -1
  L2_2 = "GO"
  L3_2 = "HUD_MINI_GAME_SOUNDSET"
  L4_2 = true
  L0_2(L1_2, L2_2, L3_2, L4_2)
end
L31_1.countdownEnd = L32_1
function L32_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  function L1_2(A0_3)
    local L1_3, L2_3
    L1_3 = BeginTextCommandScaleformString
    L2_3 = "STRING"
    L1_3(L2_3)
    L1_3 = AddTextComponentScaleform
    L2_3 = A0_3
    L1_3(L2_3)
    L1_3 = EndTextCommandScaleformString
    L1_3()
  end
  function L2_2(A0_3)
    local L1_3, L2_3
    L1_3 = _ENV
    L2_3 = "ScaleformMovieMethodAddParamPlayerNameString"
    L1_3 = L1_3[L2_3]
    L2_3 = A0_3
    L1_3(L2_3)
  end
  L3_2 = RequestScaleformMovie
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  while true do
    L4_2 = L14_1
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    if L4_2 then
      break
    end
    L4_2 = L13_1
    L5_2 = 0
    L4_2(L5_2)
  end
  L4_2 = L12_1
  L5_2 = L3_2
  L6_2 = 255
  L7_2 = 255
  L8_2 = 255
  L9_2 = 0
  L10_2 = 0
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L4_2 = PushScaleformMovieFunction
  L5_2 = L3_2
  L6_2 = "CLEAR_ALL"
  L4_2(L5_2, L6_2)
  L4_2 = PopScaleformMovieFunctionVoid
  L4_2()
  L4_2 = PushScaleformMovieFunction
  L5_2 = L3_2
  L6_2 = "SET_CLEAR_SPACE"
  L4_2(L5_2, L6_2)
  L4_2 = PushScaleformMovieFunctionParameterInt
  L5_2 = 200
  L4_2(L5_2)
  L4_2 = PopScaleformMovieFunctionVoid
  L4_2()
  L4_2 = PushScaleformMovieFunction
  L5_2 = L3_2
  L6_2 = "SET_DATA_SLOT"
  L4_2(L5_2, L6_2)
  L4_2 = PushScaleformMovieFunctionParameterInt
  L5_2 = 0
  L4_2(L5_2)
  L4_2 = L2_2
  L5_2 = GetControlInstructionalButton
  L6_2 = 2
  L7_2 = L29_1.ADD_CHECKPOINT
  L8_2 = true
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2, L7_2, L8_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L4_2 = L1_2
  L5_2 = "Add Checkpoint"
  L4_2(L5_2)
  L4_2 = PopScaleformMovieFunctionVoid
  L4_2()
  L4_2 = PushScaleformMovieFunction
  L5_2 = L3_2
  L6_2 = "SET_DATA_SLOT"
  L4_2(L5_2, L6_2)
  L4_2 = PushScaleformMovieFunctionParameterInt
  L5_2 = 1
  L4_2(L5_2)
  L4_2 = L2_2
  L5_2 = GetControlInstructionalButton
  L6_2 = 2
  L7_2 = L29_1.REMOVE_CHECKPOINT
  L8_2 = true
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2, L7_2, L8_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L4_2 = L1_2
  L5_2 = "Remove Checkpoint"
  L4_2(L5_2)
  L4_2 = PopScaleformMovieFunctionVoid
  L4_2()
  L4_2 = PushScaleformMovieFunction
  L5_2 = L3_2
  L6_2 = "SET_DATA_SLOT"
  L4_2(L5_2, L6_2)
  L4_2 = PushScaleformMovieFunctionParameterInt
  L5_2 = 2
  L4_2(L5_2)
  L4_2 = L2_2
  L5_2 = GetControlInstructionalButton
  L6_2 = 2
  L7_2 = L29_1.FINISH
  L8_2 = true
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2, L7_2, L8_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L4_2 = L1_2
  L5_2 = "Finish"
  L4_2(L5_2)
  L4_2 = PopScaleformMovieFunctionVoid
  L4_2()
  L4_2 = PushScaleformMovieFunction
  L5_2 = L3_2
  L6_2 = "SET_DATA_SLOT"
  L4_2(L5_2, L6_2)
  L4_2 = PushScaleformMovieFunctionParameterInt
  L5_2 = 3
  L4_2(L5_2)
  L4_2 = L2_2
  L5_2 = GetControlInstructionalButton
  L6_2 = 2
  L7_2 = L29_1.CANCEL
  L8_2 = true
  L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L5_2(L6_2, L7_2, L8_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  L4_2 = L1_2
  L5_2 = "Cancel"
  L4_2(L5_2)
  L4_2 = PopScaleformMovieFunctionVoid
  L4_2()
  L4_2 = PushScaleformMovieFunction
  L5_2 = L3_2
  L6_2 = "DRAW_INSTRUCTIONAL_BUTTONS"
  L4_2(L5_2, L6_2)
  L4_2 = PopScaleformMovieFunctionVoid
  L4_2()
  L4_2 = PushScaleformMovieFunction
  L5_2 = L3_2
  L6_2 = "SET_BACKGROUND_COLOUR"
  L4_2(L5_2, L6_2)
  L4_2 = PushScaleformMovieFunctionParameterInt
  L5_2 = 0
  L4_2(L5_2)
  L4_2 = PushScaleformMovieFunctionParameterInt
  L5_2 = 0
  L4_2(L5_2)
  L4_2 = PushScaleformMovieFunctionParameterInt
  L5_2 = 0
  L4_2(L5_2)
  L4_2 = PushScaleformMovieFunctionParameterInt
  L5_2 = 80
  L4_2(L5_2)
  L4_2 = PopScaleformMovieFunctionVoid
  L4_2()
  return L3_2
end
function L33_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L4_2 = L15_1
  L5_2 = 4
  L4_2(L5_2)
  L4_2 = L16_1
  L5_2 = 7
  L4_2(L5_2)
  L4_2 = L17_1
  L5_2 = A3_2
  L6_2 = A3_2
  L4_2(L5_2, L6_2)
  L4_2 = L18_1
  L5_2 = 255
  L6_2 = 255
  L7_2 = 255
  L8_2 = 255
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = L19_1
  L5_2 = 0
  L6_2 = 0
  L7_2 = 0
  L8_2 = 0
  L9_2 = 255
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L4_2 = L19_1
  L4_2()
  L4_2 = L20_1
  L5_2 = 4
  L6_2 = 0
  L7_2 = 0
  L8_2 = 0
  L9_2 = 255
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
  L4_2 = L21_1
  L4_2()
  L4_2 = L22_1
  L5_2 = "STRING"
  L4_2(L5_2)
  L4_2 = L23_1
  L5_2 = A2_2
  L4_2(L5_2)
  L4_2 = L24_1
  L5_2 = A0_2
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
end
function L34_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  if 0 == A0_2 or 0 == A1_2 then
    return
  end
  L2_2 = L26_1
  L3_2 = A0_2
  L4_2 = A1_2
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L26_1
  L3_2 = A1_2
  L4_2 = A0_2
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
end
function L35_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  L2_2 = L9_1
  L3_2 = 12
  L4_2 = A0_2.x
  L5_2 = A0_2.y
  L6_2 = A0_2.z
  L6_2 = L6_2 + 5.0
  L7_2 = A1_2
  if L7_2 then
    L7_2 = L7_2.x
  end
  if not L7_2 then
    L7_2 = 0.0
  end
  L8_2 = A1_2
  if L8_2 then
    L8_2 = L8_2.y
  end
  if not L8_2 then
    L8_2 = 0.0
  end
  L9_2 = A1_2
  if L9_2 then
    L9_2 = L9_2.z
  end
  if not L9_2 then
    L9_2 = 0.0
  end
  L10_2 = L28_1
  L11_2 = 255
  L12_2 = 128
  L13_2 = 0
  L14_2 = 100
  L15_2 = 0
  return L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2)
end
function L36_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L0_2 = L25_1
  L1_2 = L8_1
  L1_2 = L1_2()
  L2_2 = false
  L0_2 = L0_2(L1_2, L2_2)
  L1_2 = SetVehicleBurnout
  L2_2 = L0_2
  L3_2 = true
  L1_2(L2_2, L3_2)
  L1_2 = L27_1
  L2_2 = "mp_big_message_freemode"
  L3_2 = "SHOW_SHARD_WASTED_MP_MESSAGE"
  function L4_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L1_3 = RequestScaleformMovie
    L2_3 = L2_2
    L1_3 = L1_3(L2_3)
    L2_3 = L7_1
    L2_3 = L2_3()
    while true do
      L3_3 = L14_1
      L4_3 = L1_3
      L3_3 = L3_3(L4_3)
      if L3_3 then
        break
      end
      L3_3 = L7_1
      L3_3 = L3_3()
      L3_3 = L3_3 - L2_3
      L4_3 = 5000
      if L3_3 > L4_3 then
        L3_3 = print
        L4_3 = "Failed to load scaleform after 5 seconds"
        L3_3(L4_3)
        L3_3 = nil
        return L3_3
      end
      L3_3 = L13_1
      L4_3 = 0
      L3_3(L4_3)
    end
    L3_3 = BeginScaleformMovieMethod
    L4_3 = L1_3
    L5_3 = L3_2
    L3_3(L4_3, L5_3)
    L3_3 = PushScaleformMovieMethodParameterString
    L4_3 = A0_3
    L3_3(L4_3)
    L3_3 = EndScaleformMovieMethod
    L3_3()
    return L1_3
  end
  L5_2 = L4_2
  L6_2 = tostring
  L7_2 = L1_2
  L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
  L5_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  if not L5_2 then
    return
  end
  L6_2 = SetInterval
  function L7_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
    L0_3 = L5_2
    if L0_3 then
      L0_3 = L12_1
      L1_3 = L5_2
      L2_3 = 255
      L3_3 = 255
      L4_3 = 255
      L5_3 = 255
      L6_3 = 0
      L0_3(L1_3, L2_3, L3_3, L4_3, L5_3, L6_3)
    end
  end
  L8_2 = 0
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = L31_1.countdown
  L7_2()
  function L7_2(A0_3)
    local L1_3, L2_3, L3_3
    L1_3 = L5_2
    if L1_3 then
      L1_3 = SetScaleformMovieAsNoLongerNeeded
      L2_3 = L5_2
      L1_3(L2_3)
    end
    L1_3 = L4_2
    L2_3 = A0_3
    L1_3 = L1_3(L2_3)
    L5_2 = L1_3
    L1_3 = L5_2
    if not L1_3 then
      L1_3 = print
      L2_3 = "Failed to create scaleform for text: "
      L3_3 = A0_3
      L2_3 = L2_3 .. L3_3
      L1_3(L2_3)
      L1_3 = false
      return L1_3
    end
    L1_3 = true
    return L1_3
  end
  L8_2 = CreateThread
  function L9_2()
    local L0_3, L1_3, L2_3
    while true do
      L0_3 = L1_2
      if not (L0_3 > 0) then
        break
      end
      L0_3 = L13_1
      L1_3 = 1000
      L0_3(L1_3)
      L0_3 = L1_2
      L0_3 = L0_3 - 1
      L1_2 = L0_3
      L0_3 = L1_2
      if 0 == L0_3 then
        L0_3 = L13_1
        L1_3 = 1000
        L0_3(L1_3)
        L0_3 = SetVehicleBurnout
        L1_3 = L0_2
        L2_3 = false
        L0_3(L1_3, L2_3)
      end
    end
  end
  L8_2(L9_2)
  L8_2 = CreateThread
  function L9_2()
    local L0_3, L1_3, L2_3
    while true do
      L0_3 = L1_2
      if not (L0_3 > 0) then
        break
      end
      L0_3 = L13_1
      L1_3 = 1000
      L0_3(L1_3)
      L0_3 = L1_2
      if 0 == L0_3 then
        L0_3 = L31_1.countdownEnd
        L0_3()
        L0_3 = L7_2
        L1_3 = Locales
        L1_3 = L1_3.race_started
        L0_3 = L0_3(L1_3)
        if not L0_3 then
          break
        end
      else
        L0_3 = L7_2
        L1_3 = tostring
        L2_3 = L1_2
        L1_3, L2_3 = L1_3(L2_3)
        L0_3 = L0_3(L1_3, L2_3)
        if not L0_3 then
          break
        end
        L0_3 = L31_1.countdown
        L0_3()
      end
    end
    L0_3 = L6_2
    if L0_3 then
      L0_3 = ClearInterval
      L1_3 = L6_2
      L0_3(L1_3)
    end
    L0_3 = L5_2
    if L0_3 then
      L0_3 = SetScaleformMovieAsNoLongerNeeded
      L1_3 = L5_2
      L0_3(L1_3)
    end
  end
  L8_2(L9_2)
end
function L37_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = true
  L30_1 = L1_2
  L1_2 = L8_1
  L1_2 = L1_2()
  L2_2 = {}
  L3_2 = CreateThread
  function L4_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L0_3 = L32_1
    L1_3 = "instructional_buttons"
    L0_3 = L0_3(L1_3)
    while true do
      L1_3 = L30_1
      if not L1_3 then
        break
      end
      L1_3 = L13_1
      L2_3 = 0
      L1_3(L2_3)
      L1_3 = L12_1
      L2_3 = L0_3
      L3_3 = 255
      L4_3 = 255
      L5_3 = 255
      L6_3 = 255
      L7_3 = 0
      L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3)
      L1_3 = L33_1
      L2_3 = 0.75
      L3_3 = 0.85
      L4_3 = "%s: %s"
      L5_3 = L4_3
      L4_3 = L4_3.format
      L6_3 = Locales
      L6_3 = L6_3.checkpoints
      L7_3 = L2_2
      L7_3 = #L7_3
      L4_3 = L4_3(L5_3, L6_3, L7_3)
      L5_3 = 1.0
      L1_3(L2_3, L3_3, L4_3, L5_3)
    end
  end
  L3_2(L4_2)
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3
    L0_3 = GetEntityCoords
    L1_3 = L1_2
    L0_3 = L0_3(L1_3)
    L1_3 = AddBlipForCoord
    L2_3 = L0_3.x
    L3_3 = L0_3.y
    L4_3 = L0_3.z
    L1_3 = L1_3(L2_3, L3_3, L4_3)
    L2_3 = L2_2
    L2_3 = #L2_3
    L2_3 = L2_3 + 1
    if 1 == L2_3 then
      L3_3 = SetBlipSprite
      L4_3 = L1_3
      L5_3 = 309
      L3_3(L4_3, L5_3)
      L3_3 = SetBlipColour
      L4_3 = L1_3
      L5_3 = 5
      L3_3(L4_3, L5_3)
    elseif L2_3 > 2 then
      L3_3 = SetBlipSprite
      L5_3 = L2_3 - 1
      L4_3 = L2_2
      L4_3 = L4_3[L5_3]
      L4_3 = L4_3.blip
      L5_3 = 1
      L3_3(L4_3, L5_3)
      L3_3 = SetBlipSprite
      L4_3 = L1_3
      L5_3 = 38
      L3_3(L4_3, L5_3)
    else
      L3_3 = SetBlipSprite
      L4_3 = L1_3
      L5_3 = 1
      L3_3(L4_3, L5_3)
    end
    L3_3 = L2_2
    L4_3 = Ok
    L4_3 = L4_3.points
    L4_3 = L4_3.new
    L5_3 = {}
    L5_3.coords = L0_3
    L5_3.distance = 7
    L5_3.blip = L1_3
    L6_3 = L35_1
    L7_3 = L0_3
    L8_3 = vec3
    L9_3 = 0
    L10_3 = 0
    L11_3 = 0
    L8_3, L9_3, L10_3, L11_3 = L8_3(L9_3, L10_3, L11_3)
    L6_3 = L6_3(L7_3, L8_3, L9_3, L10_3, L11_3)
    L5_3.checkpoint = L6_3
    function L6_3()
      local L0_4, L1_4
      L0_4 = L31_1.checkpoint
      L0_4()
    end
    L5_3.onEnter = L6_3
    L4_3 = L4_3(L5_3)
    L3_3[L2_3] = L4_3
    L3_3 = {}
    L4_3 = L6_1
    L5_3 = L2_2
    L4_3, L5_3, L6_3, L7_3 = L4_3(L5_3)
    for L8_3, L9_3 in L4_3, L5_3, L6_3, L7_3 do
      L10_3 = #L3_3
      L10_3 = L10_3 + 1
      L11_3 = L9_3.coords
      L3_3[L10_3] = L11_3
    end
  end
  L4_2 = CreateThread
  function L5_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    while true do
      L0_3 = L30_1
      if not L0_3 then
        break
      end
      L0_3 = L10_1
      L1_3 = 0
      L2_3 = L29_1.ADD_CHECKPOINT
      L3_3 = true
      L0_3(L1_3, L2_3, L3_3)
      L0_3 = L10_1
      L1_3 = 0
      L2_3 = L29_1.REMOVE_CHECKPOINT
      L3_3 = true
      L0_3(L1_3, L2_3, L3_3)
      L0_3 = L10_1
      L1_3 = 0
      L2_3 = L29_1.FINISH
      L3_3 = true
      L0_3(L1_3, L2_3, L3_3)
      L0_3 = L10_1
      L1_3 = 0
      L2_3 = L29_1.CANCEL
      L3_3 = true
      L0_3(L1_3, L2_3, L3_3)
      L0_3 = L11_1
      L1_3 = 0
      L2_3 = L29_1.ADD_CHECKPOINT
      L0_3 = L0_3(L1_3, L2_3)
      if L0_3 then
        L0_3 = L31_1.select
        L0_3()
        L0_3 = L3_2
        L0_3()
      else
        L0_3 = L11_1
        L1_3 = 0
        L2_3 = L29_1.REMOVE_CHECKPOINT
        L0_3 = L0_3(L1_3, L2_3)
        if L0_3 then
          L0_3 = L2_2
          L0_3 = #L0_3
          if L0_3 > 0 then
            L0_3 = L31_1.back
            L0_3()
            L0_3 = RemoveBlip
            L1_3 = L2_2
            L2_3 = #L1_3
            L1_3 = L2_2
            L1_3 = L1_3[L2_3]
            L1_3 = L1_3.blip
            L0_3(L1_3)
            L0_3 = DeleteCheckpoint
            L1_3 = L2_2
            L2_3 = #L1_3
            L1_3 = L2_2
            L1_3 = L1_3[L2_3]
            L1_3 = L1_3.checkpoint
            L0_3(L1_3)
            L0_3 = L2_2
            L1_3 = #L0_3
            L0_3 = L2_2
            L0_3 = L0_3[L1_3]
            L1_3 = L0_3
            L0_3 = L0_3.remove
            L0_3(L1_3)
            L0_3 = L2_2
            L1_3 = #L0_3
            L0_3 = L2_2
            L0_3[L1_3] = nil
          end
        else
          L0_3 = L11_1
          L1_3 = 0
          L2_3 = L29_1.FINISH
          L0_3 = L0_3(L1_3, L2_3)
          if L0_3 then
            L0_3 = L2_2
            L0_3 = #L0_3
            if L0_3 < 2 then
              L0_3 = notifyDI
              L1_3 = {}
              L1_3.app = "racing"
              L1_3.duration = 3000
              L2_3 = Locales
              L2_3 = L2_3.error
              L1_3.title = L2_3
              L2_3 = Locales
              L2_3 = L2_3.route_needs_at_least_2_points
              L1_3.text = L2_3
              L0_3(L1_3)
            else
              L0_3 = false
              L30_1 = L0_3
              L0_3 = {}
              L1_3 = L2_1
              L2_3 = L2_2
              L1_3, L2_3, L3_3, L4_3 = L1_3(L2_3)
              for L5_3, L6_3 in L1_3, L2_3, L3_3, L4_3 do
                L7_3 = L6_3.coords
                L0_3[L5_3] = L7_3
              end
              L1_3 = GetNameOfZone
              L2_3 = L0_3[1]
              L2_3 = L2_3.x
              L3_3 = L0_3[2]
              L3_3 = L3_3.y
              L4_3 = L0_3[3]
              L4_3 = L4_3.z
              L1_3 = L1_3(L2_3, L3_3, L4_3)
              L2_3 = triggerServerEvent
              L3_3 = "racing:createRoute"
              L4_3 = {}
              L4_3.coords = L0_3
              L4_3.zone_name = L1_3
              L5_3 = A0_2
              L4_3.title = L5_3
              L2_3(L3_3, L4_3)
            end
          else
            L0_3 = L11_1
            L1_3 = 0
            L2_3 = L29_1.CANCEL
            L0_3 = L0_3(L1_3, L2_3)
            if L0_3 then
              L0_3 = false
              L30_1 = L0_3
            end
          end
        end
      end
      L0_3 = L13_1
      L1_3 = 0
      L0_3(L1_3)
    end
    L0_3 = L2_1
    L1_3 = L2_2
    L0_3, L1_3, L2_3, L3_3 = L0_3(L1_3)
    for L4_3, L5_3 in L0_3, L1_3, L2_3, L3_3 do
      L6_3 = RemoveBlip
      L7_3 = L5_3.blip
      L6_3(L7_3)
      L6_3 = DeleteCheckpoint
      L7_3 = L5_3.checkpoint
      L6_3(L7_3)
      L7_3 = L5_3
      L6_3 = L5_3.remove
      L6_3(L7_3)
    end
  end
  L4_2(L5_2)
end
L38_1 = 1
L39_1 = 0
L40_1 = 0
L41_1 = 0
L42_1 = {}
L43_1 = {}
L44_1 = {}
L45_1 = {}
L45_1.id = ""
L46_1 = raceStates
L46_1 = L46_1.none
L45_1.state = L46_1
L46_1 = {}
L45_1.checkpoints = L46_1
L45_1.laps = 1
L46_1 = {}
L45_1.participants = L46_1
L45_1.timeoutEnd = 0
L45_1.startTime = 0
L45_1.isHost = false
function L46_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = ClearGpsCustomRoute
  L1_2()
  A0_2.id = ""
  L1_2 = {}
  A0_2.participants = L1_2
  L1_2 = raceStates
  L1_2 = L1_2.none
  A0_2.state = L1_2
  A0_2.isHost = false
  L1_2 = L39_1
  if L1_2 then
    L1_2 = DeleteCheckpoint
    L2_2 = L39_1
    L1_2(L2_2)
  end
  L1_2 = L2_1
  L2_2 = L43_1
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = DeleteCheckpoint
    L8_2 = L6_2.checkpoint
    L7_2(L8_2)
    L8_2 = L6_2
    L7_2 = L6_2.remove
    L7_2(L8_2)
  end
  L1_2 = 0
  L41_1 = L1_2
end
L45_1.reset = L46_1
function L46_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L1_2 = A0_2.checkpoints
  L1_2 = L1_2[1]
  L2_2 = A0_2.checkpoints
  L2_2 = L2_2[2]
  L3_2 = L9_1
  L4_2 = 21
  L5_2 = L1_2.x
  L6_2 = L1_2.y
  L7_2 = L1_2.z
  L7_2 = L7_2 + 5.0
  L8_2 = L2_2.x
  L9_2 = L2_2.y
  L10_2 = L2_2.z
  L11_2 = L28_1
  L12_2 = 255
  L13_2 = 128
  L14_2 = 0
  L15_2 = 100
  L16_2 = 0
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L39_1 = L3_2
end
L45_1.drawStartCheckpoint = L46_1
function L46_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = table
  L1_2 = L1_2.sort
  L2_2 = A0_2.participants
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3
    L2_3 = A0_3.checkpoints
    L3_3 = A1_3.checkpoints
    if L2_3 == L3_3 then
      L3_3 = A0_3.source
      L2_3 = L44_1
      L2_3 = L2_3[L3_3]
      if not L2_3 then
        L2_3 = 0
      end
      L4_3 = A1_3.source
      L3_3 = L44_1
      L3_3 = L3_3[L4_3]
      if not L3_3 then
        L3_3 = 0
      end
      L2_3 = L2_3 < L3_3
      return L2_3
    end
    L2_3 = A0_3.checkpoints
    L3_3 = A1_3.checkpoints
    L2_3 = L2_3 > L3_3
    return L2_3
  end
  L1_2(L2_2, L3_2)
end
L45_1.orderParticipants = L46_1
function L46_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Ok
  L1_2 = L1_2.array
  L1_2 = L1_2.findIndex
  L2_2 = A0_2.participants
  function L3_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.source
    L2_3 = CachedServerId
    L1_3 = L1_3 == L2_3
    return L1_3
  end
  return L1_2(L2_2, L3_2)
end
L45_1.getMyPosition = L46_1
function L46_1(A0_2)
  local L1_2, L2_2
  L1_2 = A0_2.state
  L2_2 = raceStates
  L2_2 = L2_2.active
  if L1_2 ~= L2_2 then
    return
  end
  L1_2 = L7_1
  L1_2 = L1_2()
  L2_2 = L0_1.finish_timeout
  L2_2 = L2_2 * 1000
  L1_2 = L1_2 + L2_2
  A0_2.timeoutEnd = L1_2
  L1_2 = raceStates
  L1_2 = L1_2.ending
  A0_2.state = L1_2
end
L45_1.ending = L46_1
function L46_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L1_2 = ClearGpsCustomRoute
  L1_2()
  L1_2 = StartGpsCustomRoute
  L2_2 = 6
  L3_2 = false
  L4_2 = true
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = L2_1
  L2_2 = A0_2.checkpoints
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = AddPointToGpsCustomRoute
    L8_2 = L6_2.x
    L9_2 = L6_2.y
    L10_2 = L6_2.z
    L7_2(L8_2, L9_2, L10_2)
  end
  L1_2 = SetGpsCustomRouteRender
  L2_2 = true
  L3_2 = 8
  L4_2 = 8
  L1_2(L2_2, L3_2, L4_2)
end
L45_1.createRoutePreviewGPS = L46_1
function L46_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
  L0_2 = L42_1
  L0_2 = #L0_2
  if 0 == L0_2 then
    return
  end
  L0_2 = table
  L0_2 = L0_2.remove
  L1_2 = L42_1
  L2_2 = 1
  L0_2 = L0_2(L1_2, L2_2)
  L1_2 = ClearGpsCustomRoute
  L1_2()
  L1_2 = AddPointToGpsCustomRoute
  L2_2 = L0_2.coords
  L2_2 = L2_2.x
  L3_2 = L0_2.coords
  L3_2 = L3_2.y
  L4_2 = L0_2.coords
  L4_2 = L4_2.z
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = SetGpsCustomRouteRender
  L2_2 = true
  L3_2 = 8
  L4_2 = 8
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = Ok
  L1_2 = L1_2.points
  L1_2 = L1_2.new
  L2_2 = {}
  L3_2 = L0_2.coords
  L2_2.coords = L3_2
  L2_2.distance = 5
  L1_2 = L1_2(L2_2)
  function L2_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3
    L2_3 = CachedServerId
    L1_3 = L44_1
    L3_3 = L7_1
    L3_3 = L3_3()
    L1_3[L2_3] = L3_3
    L1_3 = triggerServerEvent
    L2_3 = "racing:crossCheckPoint"
    L1_3(L2_3)
    L1_3 = A0_3.checkpoint
    if L1_3 then
      L1_3 = DeleteCheckpoint
      L2_3 = A0_3.checkpoint
      L1_3(L2_3)
    end
    L1_3 = PlaySoundFrontend
    L2_3 = -1
    L3_3 = "RACE_PLACED"
    L4_3 = "HUD_AWARDS"
    L5_3 = true
    L1_3(L2_3, L3_3, L4_3, L5_3)
    L2_3 = A0_3
    L1_3 = A0_3.remove
    L1_3(L2_3)
    L1_3 = L41_1
    L1_3 = L1_3 + 1
    L41_1 = L1_3
    L1_3 = L46_1
    L1_3()
  end
  L1_2.onEnter = L2_2
  L2_2 = L42_1
  L2_2 = L2_2[1]
  if L2_2 then
    L2_2 = L2_2.coords
  end
  if not L2_2 then
    L2_2 = vec3
    L3_2 = 0
    L4_2 = 0
    L5_2 = 0
    L2_2 = L2_2(L3_2, L4_2, L5_2)
  end
  L3_2 = L9_1
  L4_2 = L0_2.checkpointType
  L5_2 = L0_2.coords
  L5_2 = L5_2.x
  L6_2 = L0_2.coords
  L6_2 = L6_2.y
  L7_2 = L0_2.coords
  L7_2 = L7_2.z
  L7_2 = L7_2 + 5.0
  L8_2 = L2_2.x
  L9_2 = L2_2.y
  L10_2 = L2_2.z
  L11_2 = L28_1
  L12_2 = 255
  L13_2 = 128
  L14_2 = 0
  L15_2 = 100
  L16_2 = 0
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2)
  L1_2.checkpoint = L3_2
  L3_2 = L43_1
  L3_2 = #L3_2
  L4_2 = L3_2 + 1
  L3_2 = L43_1
  L3_2[L4_2] = L1_2
end
function L47_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = #A0_2
  L2_2 = L45_1.laps
  L1_2 = L1_2 * L2_2
  L40_1 = L1_2
  L1_2 = 1
  L2_2 = L40_1
  L3_2 = 1
  for L4_2 = L1_2, L2_2, L3_2 do
    L5_2 = #A0_2
    L5_2 = L4_2 % L5_2
    L6_2 = nil
    if 0 == L5_2 then
      L5_2 = #A0_2
    end
    L7_2 = #A0_2
    if L5_2 == L7_2 then
      L7_2 = L40_1
      if L4_2 == L7_2 then
        L6_2 = 10
      else
        L6_2 = 9
      end
    else
      L6_2 = 12
    end
    L7_2 = A0_2[L5_2]
    L8_2 = L42_1
    L9_2 = {}
    L9_2.coords = L7_2
    L9_2.checkpointType = L6_2
    L8_2[L4_2] = L9_2
  end
  L1_2 = L46_1
  L1_2()
end
L48_1 = AddStateBagChangeHandler
L49_1 = "okokPhone:racing:totalCheckpoints"
L50_1 = nil
function L51_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L3_2 = L45_1.state
  L3_2 = not L3_2
  L4_2 = raceStates
  L4_2 = L4_2.active
  if L3_2 == L4_2 then
    return
  end
  L3_2 = GetPlayerFromStateBagName
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L4_2 = GetPlayerServerId
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L5_2 = 1
  L6_2 = L45_1.participants
  L6_2 = #L6_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L45_1.participants
    L9_2 = L9_2[L8_2]
    L9_2 = L9_2.source
    if L9_2 == L4_2 then
      L9_2 = L45_1.participants
      L9_2 = L9_2[L8_2]
      L9_2.checkpoints = A2_2
      L9_2 = L44_1
      L10_2 = L7_1
      L10_2 = L10_2()
      L9_2[L4_2] = L10_2
      break
    end
  end
  L5_2 = L45_1
  L6_2 = L5_2
  L5_2 = L5_2.orderParticipants
  L5_2(L6_2)
  L5_2 = L45_1
  L6_2 = L5_2
  L5_2 = L5_2.getMyPosition
  L5_2 = L5_2(L6_2)
  L38_1 = L5_2
end
L48_1(L49_1, L50_1, L51_1)
L48_1 = RegisterNUIServer
L49_1 = "racing:login"
L48_1(L49_1)
L48_1 = RegisterNUIServer
L49_1 = "racing:createRace"
L48_1(L49_1)
L48_1 = RegisterNUIServer
L49_1 = "racing:withdrawBalance"
L48_1(L49_1)
L48_1 = RegisterNUIServer
L49_1 = "racing:startRace"
L48_1(L49_1)
L48_1 = RegisterNUIServerCallback
L49_1 = "racing:getProfile"
L48_1(L49_1)
L48_1 = RegisterNUIServerCallback
L49_1 = "racing:getLeaderboard"
L48_1(L49_1)
L48_1 = RegisterNuiCallback
L49_1 = "racing:abandonRace"
function L50_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = triggerServerCallback
  L3_2 = "racing:abandonRace"
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L45_1
    L4_2 = L3_2
    L3_2 = L3_2.reset
    L3_2(L4_2)
  end
  L3_2 = A1_2
  L4_2 = L2_2
  L3_2(L4_2)
end
L48_1(L49_1, L50_1)
L48_1 = RegisterNetEventOK
L49_1 = "racing:setWaypoint"
function L50_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = SetNewWaypoint
  L2_2 = A0_2.x
  L3_2 = A0_2.y
  L1_2(L2_2, L3_2)
end
L48_1(L49_1, L50_1)
L48_1 = RegisterNetEventOK
L49_1 = "racing:playerLeft"
function L50_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = Ok
  L2_2 = L2_2.array
  L2_2 = L2_2.filter
  L3_2 = L45_1.participants
  function L4_2(A0_3)
    local L1_3, L2_3
    L1_3 = A0_3.source
    L2_3 = A0_2
    L1_3 = L1_3 ~= L2_3
    return L1_3
  end
  L2_2 = L2_2(L3_2, L4_2)
  L45_1.participants = L2_2
  L45_1.state = A1_2
  L2_2 = fetchNUI
  L3_2 = "racing:raceParticipantsUpdate"
  L4_2 = L45_1.participants
  L2_2(L3_2, L4_2)
end
L48_1(L49_1, L50_1)
L48_1 = RegisterNetEventOK
L49_1 = "racing:updateRaceData"
function L50_1(A0_2)
  local L1_2
  L1_2 = A0_2.participants
  L45_1.participants = L1_2
  L1_2 = A0_2.state
  L45_1.state = L1_2
  L1_2 = A0_2.startTimestamp
  L45_1.startTime = L1_2
  L1_2 = A0_2.id
  L45_1.id = L1_2
  L1_2 = A0_2.checkpoints
  L45_1.checkpoints = L1_2
  L1_2 = A0_2.laps
  L45_1.laps = L1_2
end
L48_1(L49_1, L50_1)
L48_1 = RegisterNetEventOK
L49_1 = "racing:canceled"
function L50_1()
  local L0_2, L1_2, L2_2
  L0_2 = L45_1
  L1_2 = L0_2
  L0_2 = L0_2.reset
  L0_2(L1_2)
  L0_2 = notifyDI
  L1_2 = {}
  L1_2.app = "racing"
  L1_2.duration = 3000
  L2_2 = Locales
  L2_2 = L2_2.event_canceled
  L1_2.title = L2_2
  L2_2 = Locales
  L2_2 = L2_2.race_has_been_canceled
  L1_2.text = L2_2
  L0_2(L1_2)
end
L48_1(L49_1, L50_1)
L48_1 = RegisterNetEventOK
L49_1 = "racing:started"
function L50_1()
  local L0_2, L1_2
  L0_2 = raceStates
  L0_2 = L0_2.active
  L45_1.state = L0_2
  L0_2 = DeleteCheckpoint
  L1_2 = L39_1
  L0_2(L1_2)
  L0_2 = L45_1
  L1_2 = L0_2
  L0_2 = L0_2.getMyPosition
  L0_2 = L0_2(L1_2)
  L38_1 = L0_2
  L0_2 = L36_1
  L0_2()
  L0_2 = L47_1
  L1_2 = L45_1.checkpoints
  L0_2(L1_2)
end
L48_1(L49_1, L50_1)
L48_1 = RegisterNetEventOK
L49_1 = "racing:raceEnding"
function L50_1()
  local L0_2, L1_2
  L0_2 = L45_1
  L1_2 = L0_2
  L0_2 = L0_2.ending
  L0_2(L1_2)
end
L48_1(L49_1, L50_1)
L48_1 = RegisterNetEventOK
L49_1 = "racing:completed"
function L50_1()
  local L0_2, L1_2
  L0_2 = L45_1
  L1_2 = L0_2
  L0_2 = L0_2.reset
  L0_2(L1_2)
end
L48_1(L49_1, L50_1)
L48_1 = RegisterNuiCallback
L49_1 = "racing:setGPS"
function L50_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = L45_1.id
  if "" ~= L2_2 then
    L2_2 = L45_1.checkpoints
    L2_2 = L2_2[1]
    if L2_2 then
      goto lbl_12
    end
  end
  L2_2 = A1_2
  L3_2 = false
  do return L2_2(L3_2) end
  ::lbl_12::
  L2_2 = SetNewWaypoint
  L3_2 = L45_1.checkpoints
  L3_2 = L3_2[1]
  L3_2 = L3_2.x
  L4_2 = L45_1.checkpoints
  L4_2 = L4_2[1]
  L4_2 = L4_2.y
  L2_2(L3_2, L4_2)
  L2_2 = notifyDI
  L3_2 = {}
  L3_2.app = "racing"
  L3_2.duration = 3500
  L4_2 = Locales
  L4_2 = L4_2.gps
  L3_2.title = L4_2
  L4_2 = Locales
  L4_2 = L4_2.new_waypoint
  L3_2.text = L4_2
  L2_2(L3_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L48_1(L49_1, L50_1)
L48_1 = RegisterNuiCallback
L49_1 = "racing:joinPublicRace"
function L50_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = triggerServerCallback
  L3_2 = "racing:joinPublicRace"
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = A1_2
    L4_2 = false
    return L3_2(L4_2)
  end
  L3_2 = L2_2.state
  L45_1.state = L3_2
  L3_2 = L2_2.id
  L45_1.id = L3_2
  L3_2 = L2_2.participants
  L45_1.participants = L3_2
  L3_2 = L2_2.checkpoints
  L45_1.checkpoints = L3_2
  L45_1.isHost = false
  L3_2 = L2_2.laps
  L45_1.laps = L3_2
  L3_2 = L45_1
  L4_2 = L3_2
  L3_2 = L3_2.createRoutePreviewGPS
  L3_2(L4_2)
  L3_2 = L45_1
  L4_2 = L3_2
  L3_2 = L3_2.drawStartCheckpoint
  L3_2(L4_2)
  L3_2 = A1_2
  L4_2 = true
  L3_2(L4_2)
end
L48_1(L49_1, L50_1)
L48_1 = RegisterNuiCallback
L49_1 = "racing:joinPrivateRace"
function L50_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = triggerServerCallback
  L3_2 = "racing:joinPrivateRace"
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = A1_2
    L4_2 = false
    return L3_2(L4_2)
  end
  L3_2 = L2_2.state
  L45_1.state = L3_2
  L3_2 = L2_2.id
  L45_1.id = L3_2
  L3_2 = L2_2.participants
  L45_1.participants = L3_2
  L3_2 = L2_2.checkpoints
  L45_1.checkpoints = L3_2
  L45_1.isHost = false
  L3_2 = L2_2.laps
  L45_1.laps = L3_2
  L3_2 = L45_1
  L4_2 = L3_2
  L3_2 = L3_2.createRoutePreviewGPS
  L3_2(L4_2)
  L3_2 = L45_1
  L4_2 = L3_2
  L3_2 = L3_2.drawStartCheckpoint
  L3_2(L4_2)
  L3_2 = A1_2
  L4_2 = true
  L3_2(L4_2)
end
L48_1(L49_1, L50_1)
L48_1 = RegisterNuiCallback
L49_1 = "racing:createPrivateRace"
function L50_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = triggerServerCallback
  L3_2 = "racing:createPrivateRace"
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = A1_2
    L4_2 = false
    return L3_2(L4_2)
  end
  L3_2 = L2_2.state
  L45_1.state = L3_2
  L3_2 = L2_2.id
  L45_1.id = L3_2
  L3_2 = L2_2.participants
  L45_1.participants = L3_2
  L3_2 = L2_2.checkpoints
  L45_1.checkpoints = L3_2
  L45_1.isHost = true
  L3_2 = L2_2.laps
  L45_1.laps = L3_2
  L3_2 = L45_1
  L4_2 = L3_2
  L3_2 = L3_2.createRoutePreviewGPS
  L3_2(L4_2)
  L3_2 = L45_1
  L4_2 = L3_2
  L3_2 = L3_2.drawStartCheckpoint
  L3_2(L4_2)
  L3_2 = SetNewWaypoint
  L4_2 = L45_1.checkpoints
  L4_2 = L4_2[1]
  L4_2 = L4_2.x
  L5_2 = L45_1.checkpoints
  L5_2 = L5_2[1]
  L5_2 = L5_2.y
  L3_2(L4_2, L5_2)
  L3_2 = A1_2
  L4_2 = true
  L3_2(L4_2)
end
L48_1(L49_1, L50_1)
L48_1 = RegisterNuiCallback
L49_1 = "racing:getRaceData"
function L50_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A1_2
  L3_2 = {}
  L4_2 = L45_1.id
  L3_2.id = L4_2
  L4_2 = L45_1.startTime
  L3_2.startTime = L4_2
  L4_2 = L45_1.participants
  L3_2.participants = L4_2
  L4_2 = L45_1.state
  L3_2.state = L4_2
  L4_2 = L45_1.isHost
  L3_2.isHost = L4_2
  L2_2(L3_2)
end
L48_1(L49_1, L50_1)
L48_1 = RegisterNuiCallback
L49_1 = "racing:getPublicRace"
function L50_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = triggerServerCallback
  L3_2 = "racing:getPublicRace"
  L2_2 = L2_2(L3_2)
  if not L2_2 then
    L3_2 = A1_2
    L4_2 = false
    return L3_2(L4_2)
  end
  L3_2 = cachedZones
  L4_2 = L2_2.zone_name
  L3_2 = L3_2[L4_2]
  L2_2.location = L3_2
  L3_2 = A1_2
  L4_2 = L2_2
  L3_2(L4_2)
end
L48_1(L49_1, L50_1)
L48_1 = RegisterNuiCallback
L49_1 = "racing:getCurrentRaceId"
function L50_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2
  L3_2 = L45_1.id
  L2_2(L3_2)
end
L48_1(L49_1, L50_1)
L48_1 = RegisterNuiCallback
L49_1 = "racing:getRaceState"
function L50_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2
  L3_2 = L45_1.state
  L2_2(L3_2)
end
L48_1(L49_1, L50_1)
L48_1 = RegisterNuiCallback
L49_1 = "racing:getHistory"
function L50_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = triggerServerCallback
  L3_2 = "racing:getHistory"
  L2_2 = L2_2(L3_2)
  if L2_2 then
    L3_2 = L2_1
    L4_2 = L2_2
    L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
    for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
      L9_2 = cachedZones
      L10_2 = L8_2.zone_name
      L9_2 = L9_2[L10_2]
      L8_2.zone_label = L9_2
    end
    L3_2 = A1_2
    L4_2 = L2_2
    return L3_2(L4_2)
  end
  L3_2 = A1_2
  L4_2 = false
  L3_2(L4_2)
end
L48_1(L49_1, L50_1)
L48_1 = RegisterNuiCallback
L49_1 = "racing:isRacing"
function L50_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2
  L3_2 = L45_1.id
  L3_2 = "" ~= L3_2
  L2_2(L3_2)
end
L48_1(L49_1, L50_1)
L48_1 = RegisterNuiCallback
L49_1 = "racing:createRoute"
function L50_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = closePhone
  L2_2()
  L2_2 = L30_1
  if L2_2 then
    L2_2 = A1_2
    L3_2 = false
    return L2_2(L3_2)
  end
  L2_2 = L37_1
  L3_2 = A0_2
  L2_2(L3_2)
  L2_2 = A1_2
  L3_2 = true
  L2_2(L3_2)
end
L48_1(L49_1, L50_1)
L48_1 = RegisterNuiCallback
L49_1 = "racing:getRoutes"
function L50_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = triggerServerCallback
  L3_2 = "racing:getRoutes"
  L2_2 = L2_2(L3_2)
  L3_2 = {}
  L4_2 = L2_1
  L5_2 = L2_2
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
  for L8_2, L9_2 in L4_2, L5_2, L6_2, L7_2 do
    L10_2 = #L3_2
    L10_2 = L10_2 + 1
    L11_2 = {}
    L12_2 = L9_2.id
    L11_2.id = L12_2
    L12_2 = L9_2.title
    L11_2.title = L12_2
    L12_2 = cachedZones
    L13_2 = L9_2.zone_name
    L12_2 = L12_2[L13_2]
    L11_2.zone_label = L12_2
    L12_2 = L9_2.checkpoints
    L11_2.checkpoints = L12_2
    L3_2[L10_2] = L11_2
  end
  L4_2 = A1_2
  L5_2 = L3_2
  L4_2(L5_2)
end
L48_1(L49_1, L50_1)
L48_1 = SetInterval
function L49_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L0_2 = L45_1.id
  if "" == L0_2 then
    L0_2 = L13_1
    L1_2 = 300
    return L0_2(L1_2)
  end
  L0_2 = L45_1.state
  L1_2 = raceStates
  L1_2 = L1_2.active
  if L0_2 ~= L1_2 then
    L0_2 = L45_1.state
    L1_2 = raceStates
    L1_2 = L1_2.ending
    if L0_2 ~= L1_2 then
      goto lbl_215
    end
  end
  L0_2 = L8_1
  L0_2 = L0_2()
  L1_2 = L25_1
  L2_2 = L0_2
  L3_2 = false
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L0_1.ui
  L2_2 = L2_2.position
  L2_2 = L2_2.enabled
  if L2_2 then
    L2_2 = L33_1
    L3_2 = L0_1.ui
    L3_2 = L3_2.position
    L3_2 = L3_2.position
    L3_2 = L3_2.x
    L4_2 = L0_1.ui
    L4_2 = L4_2.position
    L4_2 = L4_2.position
    L4_2 = L4_2.y
    L5_2 = "%s: %s"
    L6_2 = L5_2
    L5_2 = L5_2.format
    L7_2 = Locales
    L7_2 = L7_2.position
    L8_2 = L38_1
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L6_2 = L0_1.ui
    L6_2 = L6_2.position
    L6_2 = L6_2.scale
    L2_2(L3_2, L4_2, L5_2, L6_2)
  end
  L2_2 = L0_1.ui
  L2_2 = L2_2.checkpoints
  L2_2 = L2_2.enabled
  if L2_2 then
    L2_2 = L33_1
    L3_2 = L0_1.ui
    L3_2 = L3_2.checkpoints
    L3_2 = L3_2.position
    L3_2 = L3_2.x
    L4_2 = L0_1.ui
    L4_2 = L4_2.checkpoints
    L4_2 = L4_2.position
    L4_2 = L4_2.y
    L5_2 = "%s/%s"
    L6_2 = L5_2
    L5_2 = L5_2.format
    L7_2 = L41_1
    L8_2 = L40_1
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L6_2 = L0_1.ui
    L6_2 = L6_2.checkpoints
    L6_2 = L6_2.scale
    L2_2(L3_2, L4_2, L5_2, L6_2)
  end
  L2_2 = L0_1.ui
  L2_2 = L2_2.ending_timer
  L2_2 = L2_2.enabled
  if L2_2 then
    L2_2 = L45_1.state
    L3_2 = raceStates
    L3_2 = L3_2.ending
    if L2_2 == L3_2 then
      L2_2 = L7_1
      L2_2 = L2_2()
      L3_2 = msToString
      L4_2 = L45_1.timeoutEnd
      L4_2 = L4_2 - L2_2
      L3_2 = L3_2(L4_2)
      L4_2 = L33_1
      L5_2 = L0_1.ui
      L5_2 = L5_2.ending_timer
      L5_2 = L5_2.position
      L5_2 = L5_2.x
      L6_2 = L0_1.ui
      L6_2 = L6_2.ending_timer
      L6_2 = L6_2.position
      L6_2 = L6_2.y
      L7_2 = L3_2
      L8_2 = L0_1.ui
      L8_2 = L8_2.checkpoints
      L8_2 = L8_2.scale
      L4_2(L5_2, L6_2, L7_2, L8_2)
    end
  end
  L2_2 = L3_1
  L3_2 = CachedServerId
  L4_2 = true
  L2_2(L3_2, L4_2)
  L2_2 = L10_1
  L3_2 = 0
  L4_2 = 45
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L10_1
  L3_2 = 0
  L4_2 = 263
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L10_1
  L3_2 = 0
  L4_2 = 264
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L10_1
  L3_2 = 0
  L4_2 = 140
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L10_1
  L3_2 = 0
  L4_2 = 141
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L10_1
  L3_2 = 0
  L4_2 = 142
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L10_1
  L3_2 = 0
  L4_2 = 143
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L10_1
  L3_2 = 0
  L4_2 = 24
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L10_1
  L3_2 = 0
  L4_2 = 257
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L10_1
  L3_2 = 0
  L4_2 = 69
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L10_1
  L3_2 = 0
  L4_2 = 70
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L10_1
  L3_2 = 0
  L4_2 = 91
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L10_1
  L3_2 = 0
  L4_2 = 92
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L10_1
  L3_2 = 0
  L4_2 = 114
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L10_1
  L3_2 = 0
  L4_2 = 331
  L5_2 = true
  L2_2(L3_2, L4_2, L5_2)
  L2_2 = L0_1.disable_collision
  if L2_2 then
    L2_2 = L2_1
    L3_2 = L4_1
    L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2 = L3_2()
    L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
      L8_2 = L5_1
      L9_2 = L7_2
      L8_2 = L8_2(L9_2)
      L9_2 = L25_1
      L10_2 = L8_2
      L11_2 = false
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = L34_1
      L11_2 = L0_2
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
      L10_2 = L34_1
      L11_2 = L0_2
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
      L10_2 = L34_1
      L11_2 = L1_2
      L12_2 = L8_2
      L10_2(L11_2, L12_2)
      L10_2 = L34_1
      L11_2 = L1_2
      L12_2 = L9_2
      L10_2(L11_2, L12_2)
    end
  end
  ::lbl_215::
end
L48_1(L49_1)
L48_1 = CreateThread
function L49_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2
  L0_2 = L13_1
  L1_2 = 0
  L0_2(L1_2)
  L0_2 = ClearGpsCustomRoute
  L0_2()
  L0_2 = LocalPlayer
  L0_2 = L0_2.state
  L1_2 = L0_2
  L0_2 = L0_2.set
  L2_2 = "okokPhone:racing:totalCheckpoints"
  L3_2 = 0
  L4_2 = true
  L0_2(L1_2, L2_2, L3_2, L4_2)
end
L48_1(L49_1)
