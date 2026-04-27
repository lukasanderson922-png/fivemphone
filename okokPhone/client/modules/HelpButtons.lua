local L0_1, L1_1
function L0_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = {}
  L1_2 = nil
  function L2_2()
    local L0_3, L1_3, L2_3, L3_3
    L0_3 = RequestScaleformMovie
    L1_3 = "instructional_buttons"
    L0_3 = L0_3(L1_3)
    while true do
      L1_3 = HasScaleformMovieLoaded
      L2_3 = L0_3
      L1_3 = L1_3(L2_3)
      if L1_3 then
        break
      end
      L1_3 = Citizen
      L1_3 = L1_3.Wait
      L2_3 = 0
      L1_3(L2_3)
    end
    L1_3 = BeginScaleformMovieMethod
    L2_3 = L0_3
    L3_3 = "CLEAR_ALL"
    L1_3(L2_3, L3_3)
    L1_3 = EndScaleformMovieMethod
    L1_3()
    L1_3 = BeginScaleformMovieMethod
    L2_3 = L0_3
    L3_3 = "SET_CLEAR_SPACE"
    L1_3(L2_3, L3_3)
    L1_3 = ScaleformMovieMethodAddParamInt
    L2_3 = 200
    L1_3(L2_3)
    L1_3 = EndScaleformMovieMethod
    L1_3()
    return L0_3
  end
  function L3_2(A0_3, A1_3)
    local L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3
    L2_3 = L1_2
    if not L2_3 then
      L2_3 = L2_2
      L2_3 = L2_3()
      L1_2 = L2_3
    else
      L2_3 = BeginScaleformMovieMethod
      L3_3 = L1_2
      L4_3 = "CLEAR_ALL"
      L2_3(L3_3, L4_3)
      L2_3 = EndScaleformMovieMethod
      L2_3()
    end
    L2_3 = ipairs
    L3_3 = A1_3
    L2_3, L3_3, L4_3, L5_3 = L2_3(L3_3)
    for L6_3, L7_3 in L2_3, L3_3, L4_3, L5_3 do
      L8_3 = BeginScaleformMovieMethod
      L9_3 = L1_2
      L10_3 = "SET_DATA_SLOT"
      L8_3(L9_3, L10_3)
      L8_3 = ScaleformMovieMethodAddParamInt
      L9_3 = L6_3 - 1
      L8_3(L9_3)
      L8_3 = _ENV
      L9_3 = "ScaleformMovieMethodAddParamPlayerNameString"
      L8_3 = L8_3[L9_3]
      L9_3 = GetControlInstructionalButton
      L10_3 = 2
      L11_3 = L7_3.control
      L12_3 = true
      L9_3, L10_3, L11_3, L12_3 = L9_3(L10_3, L11_3, L12_3)
      L8_3(L9_3, L10_3, L11_3, L12_3)
      L8_3 = BeginTextCommandScaleformString
      L9_3 = "STRING"
      L8_3(L9_3)
      L8_3 = AddTextComponentSubstringPlayerName
      L9_3 = L7_3.text
      L8_3(L9_3)
      L8_3 = EndTextCommandScaleformString
      L8_3()
      L8_3 = EndScaleformMovieMethod
      L8_3()
    end
    L2_3 = BeginScaleformMovieMethod
    L3_3 = L1_2
    L4_3 = "DRAW_INSTRUCTIONAL_BUTTONS"
    L2_3(L3_3, L4_3)
    L2_3 = EndScaleformMovieMethod
    L2_3()
  end
  L0_2.SetInstructionalButtons = L3_2
  function L3_2(A0_3)
    local L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3
    L1_3 = L1_2
    if L1_3 then
      L1_3 = DrawScaleformMovieFullscreen
      L2_3 = L1_2
      L3_3 = 255
      L4_3 = 255
      L5_3 = 255
      L6_3 = 255
      L7_3 = 0
      L1_3(L2_3, L3_3, L4_3, L5_3, L6_3, L7_3)
    end
  end
  L0_2.Draw = L3_2
  return L0_2
end
newInstructionalButtons = L0_1
