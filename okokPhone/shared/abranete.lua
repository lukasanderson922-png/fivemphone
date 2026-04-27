local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1, L16_1, L17_1, L18_1, L19_1, L20_1, L21_1, L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1

-- Ensure promise is available
local promise = require 'okokPhone/shared/promise'
L0_1 = IsDuplicityVersion
L0_1 = L0_1()
L1_1 = GetCurrentResourceName
L1_1 = L1_1()
L2_1 = GetGameName
L2_1 = L2_1()
L2_1 = "fxserver" == L2_1
L3_1 = "__okokPhone_cb_%s"
L4_1 = IsPauseMenuActive
L5_1 = GetControlInstructionalButton
L6_1 = _G
L7_1 = {}
L6_1.Ok = L7_1
L6_1 = Ok
if L0_1 then
  L7_1 = "server"
  if L7_1 then
    goto lbl_26
  end
end
L7_1 = "client"
::lbl_26::
L6_1.context = L7_1
function L6_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = A0_2
  L1_2 = A0_2.match
  L3_2 = "@[^%.]+"
  L1_2 = L1_2(L2_2, L3_2)
  if L1_2 then
    L3_2 = L1_2
    L2_2 = L1_2.gsub
    L4_2 = "@"
    L5_2 = ""
    L2_2 = L2_2(L3_2, L4_2, L5_2)
    L4_2 = A0_2
    L3_2 = A0_2.sub
    L5_2 = #L1_2
    L5_2 = L5_2 + 2
    L3_2 = L3_2(L4_2, L5_2)
    L4_2 = L3_2
    L3_2 = L3_2.gsub
    L5_2 = "%."
    L6_2 = "/"
    L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2, L5_2, L6_2)
    return L2_2, L3_2, L4_2, L5_2, L6_2
  end
  L2_2 = L1_1
  L4_2 = A0_2
  L3_2 = A0_2.gsub
  L5_2 = "%."
  L6_2 = "/"
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2, L5_2, L6_2)
  return L2_2, L3_2, L4_2, L5_2, L6_2
end
function L7_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L1_2 = type
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if "string" ~= L1_2 then
    L1_2 = error
    L2_2 = "file path must be a string (received '%s')"
    L3_2 = L2_2
    L2_2 = L2_2.format
    L4_2 = A0_2
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = 2
    L1_2(L2_2, L3_2)
  end
  L1_2 = L6_1
  L2_2 = A0_2
  L1_2, L2_2 = L1_2(L2_2)
  L3_2 = LoadResourceFile
  L4_2 = L1_2
  L5_2 = "%s.json"
  L6_2 = L5_2
  L5_2 = L5_2.format
  L7_2 = L2_2
  L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2(L6_2, L7_2)
  L3_2 = L3_2(L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
  if L3_2 then
    L4_2 = json
    L4_2 = L4_2.decode
    L5_2 = L3_2
    return L4_2(L5_2)
  end
  L4_2 = error
  L5_2 = [[
json file '%s' not found
	no file '@%s/%s.json']]
  L6_2 = L5_2
  L5_2 = L5_2.format
  L7_2 = A0_2
  L8_2 = L1_2
  L9_2 = L2_2
  L5_2, L6_2, L7_2, L8_2, L9_2 = L5_2(L6_2, L7_2, L8_2, L9_2)
  L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
end
LoadJson = L7_1
L7_1 = {}
L8_1 = ".lua"
L9_1 = "/init.lua"
L10_1 = ""
L7_1[1] = L8_1
L7_1[2] = L9_1
L7_1[3] = L10_1
function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L2_2 = assert
  L3_2 = nil == A1_2
  L4_2 = "env must be a table"
  L2_2(L3_2, L4_2)
  L2_2 = assert
  L3_2 = type
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  L3_2 = "string" == L3_2
  L4_2 = "path must be a string (received '%s')"
  L5_2 = L4_2
  L4_2 = L4_2.format
  L6_2 = A0_2
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L4_2(L5_2, L6_2)
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
  L2_2 = L6_1
  L3_2 = A0_2
  L2_2, L3_2 = L2_2(L3_2)
  L4_2 = ipairs
  L5_2 = L7_1
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
  for L8_2, L9_2 in L4_2, L5_2, L6_2, L7_2 do
    L10_2 = LoadResourceFile
    L11_2 = L2_2
    L12_2 = L3_2
    L13_2 = L9_2
    L12_2 = L12_2 .. L13_2
    L10_2 = L10_2(L11_2, L12_2)
    if L10_2 then
      L11_2 = assert
      L12_2 = load
      L13_2 = L10_2
      L14_2 = "@@%s/%s%s"
      L15_2 = L14_2
      L14_2 = L14_2.format
      L16_2 = L2_2
      L17_2 = L3_2
      L18_2 = L9_2
      L14_2 = L14_2(L15_2, L16_2, L17_2, L18_2)
      L15_2 = "t"
      L16_2 = A1_2 or L16_2
      if not A1_2 then
        L16_2 = _ENV
      end
      L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
      L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2)
      L12_2 = type
      L13_2 = L11_2
      L12_2 = L12_2(L13_2)
      if "function" == L12_2 then
        L12_2 = L11_2
        return L12_2()
      else
        return L11_2
      end
    end
  end
  L4_2 = error
  L5_2 = "module '%s' not found"
  L6_2 = L5_2
  L5_2 = L5_2.format
  L7_2 = A0_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = 2
  L4_2(L5_2, L6_2)
end
L9_1 = Ok
L9_1.load = L8_1
L9_1 = Ok
L9_1.require = L8_1
require = L8_1
L9_1 = {}
L9_1.disabled = false
L9_1.isPressed = false
L9_1.defaultKey = ""
L9_1.defaultMapper = "keyboard"
function L10_1(A0_2, A1_2)
  local L2_2, L3_2
  if "currentKey" == A1_2 then
    L3_2 = A0_2
    L2_2 = A0_2.getCurrentKey
    L2_2 = L2_2(L3_2)
    if L2_2 then
      goto lbl_9
    end
  end
  L2_2 = L9_1
  L2_2 = L2_2[A1_2]
  ::lbl_9::
  return L2_2
end
L9_1.__index = L10_1
function L10_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = L5_1
  L2_2 = 0
  L3_2 = A0_2.hash
  L4_2 = true
  L1_2 = L1_2(L2_2, L3_2, L4_2)
  L2_2 = L1_2
  L1_2 = L1_2.sub
  L3_2 = 3
  return L1_2(L2_2, L3_2)
end
L9_1.getCurrentKey = L10_1
function L10_1(A0_2)
  local L1_2
  L1_2 = A0_2.isPressed
  return L1_2
end
L9_1.isControlPressed = L10_1
function L10_1(A0_2, A1_2)
  A0_2.disabled = A1_2
end
L9_1.disable = L10_1
L10_1 = Ok
function L11_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = joaat
  L2_2 = "+"
  L3_2 = A0_2.name
  L2_2 = L2_2 .. L3_2
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2 | 2147483648
  A0_2.hash = L1_2
  L1_2 = setmetatable
  L2_2 = A0_2
  L3_2 = L9_1
  L1_2(L2_2, L3_2)
  L1_2 = RegisterCommand
  L2_2 = "+"
  L3_2 = A0_2.name
  L2_2 = L2_2 .. L3_2
  function L3_2()
    local L0_3, L1_3
    L0_3 = A0_2.disabled
    if not L0_3 then
      L0_3 = L4_1
      L0_3 = L0_3()
      if not L0_3 then
        goto lbl_9
      end
    end
    do return end
    ::lbl_9::
    A0_2.isPressed = true
    L0_3 = A0_2.onPressed
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.onPressed
      L0_3(L1_3)
    end
  end
  L4_2 = false
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = RegisterCommand
  L2_2 = "-"
  L3_2 = A0_2.name
  L2_2 = L2_2 .. L3_2
  function L3_2()
    local L0_3, L1_3
    L0_3 = A0_2.disabled
    if not L0_3 then
      L0_3 = L4_1
      L0_3 = L0_3()
      if not L0_3 then
        goto lbl_9
      end
    end
    do return end
    ::lbl_9::
    A0_2.isPressed = false
    L0_3 = A0_2.onReleased
    if L0_3 then
      L0_3 = A0_2
      L1_3 = L0_3
      L0_3 = L0_3.onReleased
      L0_3(L1_3)
    end
  end
  L4_2 = false
  L1_2(L2_2, L3_2, L4_2)
  L1_2 = RegisterKeyMapping
  L2_2 = "+"
  L3_2 = A0_2.name
  L2_2 = L2_2 .. L3_2
  L3_2 = A0_2.description
  L4_2 = A0_2.defaultMapper
  L5_2 = A0_2.defaultKey
  L1_2(L2_2, L3_2, L4_2, L5_2)
  L1_2 = A0_2.secondaryKey
  if L1_2 then
    L1_2 = RegisterKeyMapping
    L2_2 = "~!+"
    L3_2 = A0_2.name
    L2_2 = L2_2 .. L3_2
    L3_2 = A0_2.description
    L4_2 = A0_2.secondaryMapper
    if not L4_2 then
      L4_2 = A0_2.defaultMapper
    end
    L5_2 = A0_2.secondaryKey
    L1_2(L2_2, L3_2, L4_2, L5_2)
  end
  L1_2 = SetTimeout
  L2_2 = 500
  function L3_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3
    L0_3 = TriggerEvent
    L1_3 = "chat:removeSuggestion"
    L2_3 = "/+%s"
    L3_3 = L2_3
    L2_3 = L2_3.format
    L4_3 = A0_2.name
    L2_3, L3_3, L4_3 = L2_3(L3_3, L4_3)
    L0_3(L1_3, L2_3, L3_3, L4_3)
    L0_3 = TriggerEvent
    L1_3 = "chat:removeSuggestion"
    L2_3 = "/-%s"
    L3_3 = L2_3
    L2_3 = L2_3.format
    L4_3 = A0_2.name
    L2_3, L3_3, L4_3 = L2_3(L3_3, L4_3)
    L0_3(L1_3, L2_3, L3_3, L4_3)
  end
  L1_2(L2_2, L3_2)
  return A0_2
end
L10_1.addKeybind = L11_1
function L10_1(A0_2, A1_2, A2_2, A3_2)
  local L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  if not A3_2 then
    return A1_2
  end
  L4_2 = #A3_2
  L5_2 = 1
  L6_2 = L4_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = A1_2[L8_2]
    L10_2 = A3_2[L8_2]
    L11_2 = nil
    L12_2 = L10_2.type
    if "number" == L12_2 then
      L12_2 = tonumber
      L13_2 = L9_2
      L12_2 = L12_2(L13_2)
      L11_2 = L12_2
    else
      L12_2 = L10_2.type
      if "string" == L12_2 then
        L12_2 = tonumber
        L13_2 = L9_2
        L12_2 = L12_2(L13_2)
        L11_2 = not L12_2 and L11_2
      else
        L12_2 = L10_2.type
        if "playerId" == L12_2 then
          L11_2 = A0_2 or L11_2
          if "me" ~= L9_2 or not A0_2 then
            L12_2 = tonumber
            L13_2 = L9_2
            L12_2 = L12_2(L13_2)
            L11_2 = L12_2
          end
          if L11_2 then
            L12_2 = DoesPlayerExist
            L13_2 = L11_2
            L12_2 = L12_2(L13_2)
          end
          if not L12_2 then
            L11_2 = false
          end
        else
          L12_2 = L10_2.type
          if "longString" == L12_2 and L8_2 == L4_2 then
            if L9_2 then
              L13_2 = A2_2
              L12_2 = A2_2.find
              L14_2 = L9_2
              L15_2 = 1
              L16_2 = true
              L12_2 = L12_2(L13_2, L14_2, L15_2, L16_2)
              L11_2 = L12_2 or L11_2
              if L12_2 then
                L14_2 = A2_2
                L13_2 = A2_2.sub
                L15_2 = L12_2
                L13_2 = L13_2(L14_2, L15_2)
                L11_2 = L13_2
              end
            else
              L11_2 = nil
            end
          else
            L11_2 = L9_2
          end
        end
      end
    end
    if not L11_2 then
      L12_2 = L10_2.optional
      if L12_2 then
        L12_2 = L10_2.optional
        if not (L12_2 and L9_2) then
          goto lbl_104
        end
      end
      L12_2 = Citizen
      L12_2 = L12_2.Trace
      L13_2 = "^1command '%s' received an invalid %s for argument %s (%s), received '%s'^0\n"
      L14_2 = L13_2
      L13_2 = L13_2.format
      L15_2 = string
      L15_2 = L15_2.strsplit
      L16_2 = " "
      L17_2 = A2_2
      L15_2 = L15_2(L16_2, L17_2)
      if not L15_2 then
        L15_2 = A2_2
      end
      L16_2 = L10_2.type
      L17_2 = L8_2
      L18_2 = L10_2.name
      L19_2 = L9_2
      L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2 = L13_2(L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
      return L12_2(L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2)
    end
    ::lbl_104::
    L9_2 = L11_2
    L12_2 = L10_2.name
    A1_2[L12_2] = L9_2
    A1_2[L8_2] = nil
  end
  return A1_2
end
L11_1 = Ok
L12_1 = {}
L11_1.table = L12_1
function L11_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  A2_2 = nil == A2_2 or A2_2
  L3_2 = pairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = A0_2[L7_2]
    L10_2 = type
    L11_2 = L9_2
    L10_2 = L10_2(L11_2)
    L11_2 = type
    L12_2 = L8_2
    L11_2 = L11_2(L12_2)
    if "table" == L10_2 and "table" == L11_2 then
      L12_2 = L11_1
      L13_2 = L9_2
      L14_2 = L8_2
      L15_2 = A2_2
      L12_2(L13_2, L14_2, L15_2)
    elseif A2_2 and "number" == L10_2 and "number" == L11_2 then
      L12_2 = L9_2 + L8_2
      A0_2[L7_2] = L12_2
    else
      A0_2[L7_2] = L8_2
    end
  end
  return A0_2
end
function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L1_2 = table
  L1_2 = L1_2.clone
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  A0_2 = L1_2
  L1_2 = pairs
  L2_2 = A0_2
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = type
    L8_2 = L6_2
    L7_2 = L7_2(L8_2)
    if "table" == L7_2 then
      L7_2 = L12_1
      L8_2 = L6_2
      L7_2 = L7_2(L8_2)
      A0_2[L5_2] = L7_2
    end
  end
  return A0_2
end
L13_1 = Ok
L13_1 = L13_1.table
L13_1.deepclone = L12_1
function L13_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2
  A2_2 = nil == A2_2 or A2_2
  L3_2 = pairs
  L4_2 = A1_2
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
  for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
    L9_2 = A0_2[L7_2]
    L10_2 = type
    L11_2 = L9_2
    L10_2 = L10_2(L11_2)
    L11_2 = type
    L12_2 = L8_2
    L11_2 = L11_2(L12_2)
    if "table" == L10_2 and "table" == L11_2 then
      L12_2 = L11_1
      L13_2 = L9_2
      L14_2 = L8_2
      L15_2 = A2_2
      L12_2(L13_2, L14_2, L15_2)
    elseif A2_2 and "number" == L10_2 and "number" == L11_2 then
      L12_2 = L9_2 + L8_2
      A0_2[L7_2] = L12_2
    else
      A0_2[L7_2] = L8_2
    end
  end
  return A0_2
end
L14_1 = Ok
L14_1 = L14_1.table
L14_1.merge = L13_1
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = type
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if "table" ~= L2_2 then
    L2_2 = pairs
    L3_2 = A0_2
    L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
    for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
      if L7_2 == A1_2 then
        L8_2 = true
        return L8_2
      end
    end
    L2_2 = false
    return L2_2
  else
    L2_2 = {}
    L3_2 = pairs
    L4_2 = A0_2
    L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
    for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
      L2_2[L8_2] = true
    end
    L3_2 = pairs
    L4_2 = A1_2
    L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
    for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
      L9_2 = L2_2[L8_2]
      if not L9_2 then
        L9_2 = false
        return L9_2
      end
    end
    L3_2 = true
    return L3_2
  end
end
L15_1 = Ok
L15_1 = L15_1.table
L15_1.contains = L14_1
L15_1 = Ok
L16_1 = {}
L15_1.array = L16_1
L15_1 = table
L15_1 = L15_1.clone
L16_1 = Ok
L16_1 = L16_1.array
function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = {}
  L3_2 = 0
  L4_2 = 1
  L5_2 = #A0_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = A0_2[L7_2]
    L9_2 = A1_2
    L10_2 = L8_2
    L9_2 = L9_2(L10_2)
    if L9_2 then
      L3_2 = L3_2 + 1
      L2_2[L3_2] = L8_2
    end
  end
  return L2_2
end
L16_1.filter = L17_1
L16_1 = Ok
L16_1 = L16_1.array
function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  if A2_2 then
    L3_2 = #A0_2
    if L3_2 then
      goto lbl_7
    end
  end
  L3_2 = 1
  ::lbl_7::
  if A2_2 then
    L4_2 = 1
    if L4_2 then
      goto lbl_13
    end
  end
  L4_2 = #A0_2
  ::lbl_13::
  if A2_2 then
    L5_2 = -1
    if L5_2 then
      goto lbl_19
    end
  end
  L5_2 = 1
  ::lbl_19::
  L6_2 = L3_2
  L7_2 = L4_2
  L8_2 = L5_2
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = A0_2[L9_2]
    L11_2 = A1_2
    L12_2 = L10_2
    L11_2 = L11_2(L12_2)
    if L11_2 then
      return L9_2
    end
  end
end
L16_1.findIndex = L17_1
L16_1 = Ok
L16_1 = L16_1.array
function L17_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  if A2_2 then
    L3_2 = #A0_2
    if L3_2 then
      goto lbl_7
    end
  end
  L3_2 = 1
  ::lbl_7::
  if A2_2 then
    L4_2 = 1
    if L4_2 then
      goto lbl_13
    end
  end
  L4_2 = #A0_2
  ::lbl_13::
  if A2_2 then
    L5_2 = -1
    if L5_2 then
      goto lbl_19
    end
  end
  L5_2 = 1
  ::lbl_19::
  L6_2 = L3_2
  L7_2 = L4_2
  L8_2 = L5_2
  for L9_2 = L6_2, L7_2, L8_2 do
    L10_2 = A0_2[L9_2]
    L11_2 = A1_2
    L12_2 = L10_2
    L11_2 = L11_2(L12_2)
    if L11_2 then
      return L10_2
    end
  end
end
L16_1.find = L17_1
L16_1 = Ok
L16_1 = L16_1.array
function L17_1(A0_2, ...)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L1_2 = L15_1
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L2_2 = #A0_2
  L3_2 = {}
  L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2 = ...
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L3_2[4] = L7_2
  L3_2[5] = L8_2
  L3_2[6] = L9_2
  L3_2[7] = L10_2
  L3_2[8] = L11_2
  L3_2[9] = L12_2
  L3_2[10] = L13_2
  L4_2 = 1
  L5_2 = #L3_2
  L6_2 = 1
  for L7_2 = L4_2, L5_2, L6_2 do
    L8_2 = L3_2[L7_2]
    L9_2 = 1
    L10_2 = #L8_2
    L11_2 = 1
    for L12_2 = L9_2, L10_2, L11_2 do
      L2_2 = L2_2 + 1
      L13_2 = L8_2[L12_2]
      L1_2[L2_2] = L13_2
    end
  end
  return L1_2
end
L16_1.merge = L17_1
L16_1 = Ok
L17_1 = {}
L16_1.print = L17_1
L16_1 = Ok
L16_1 = L16_1.print
function L17_1(...)
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = print
  L1_2 = "^1[ERROR] %s^7"
  L2_2 = L1_2
  L1_2 = L1_2.format
  L3_2 = ...
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  L0_2(L1_2, L2_2, L3_2)
end
L16_1.error = L17_1
L16_1 = Ok
L16_1 = L16_1.print
function L17_1(...)
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = print
  L1_2 = "^3[WARN] %s^7"
  L2_2 = L1_2
  L1_2 = L1_2.format
  L3_2 = ...
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  L0_2(L1_2, L2_2, L3_2)
end
L16_1.warn = L17_1
L16_1 = Ok
L16_1 = L16_1.print
function L17_1(...)
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = print
  L1_2 = "^2[INFO] %s^7"
  L2_2 = L1_2
  L1_2 = L1_2.format
  L3_2 = ...
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  L0_2(L1_2, L2_2, L3_2)
end
L16_1.info = L17_1
L16_1 = Ok
L16_1 = L16_1.print
function L17_1(...)
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = print
  L1_2 = "^4[DEBUG] %s^7"
  L2_2 = L1_2
  L1_2 = L1_2.format
  L3_2 = ...
  L1_2, L2_2, L3_2 = L1_2(L2_2, L3_2)
  L0_2(L1_2, L2_2, L3_2)
end
L16_1.debug = L17_1
L16_1 = Ok
function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = RequestAnimDict
  L2_2 = A0_2
  L1_2(L2_2)
  while true do
    L1_2 = HasAnimDictLoaded
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    if L1_2 then
      break
    end
    L1_2 = Wait
    L2_2 = 0
    L1_2(L2_2)
  end
end
L16_1.requestAnimDict = L17_1
L16_1 = Ok
function L17_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = type
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if "number" ~= L1_2 then
    L1_2 = joaat
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    A0_2 = L1_2
  end
  L1_2 = IsModelValid
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if not L1_2 then
    L1_2 = IsModelInCdimage
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      L1_2 = error
      L2_2 = "Invalid model '%s'"
      L3_2 = L2_2
      L2_2 = L2_2.format
      L4_2 = A0_2
      L2_2, L3_2, L4_2 = L2_2(L3_2, L4_2)
      L1_2(L2_2, L3_2, L4_2)
    end
  end
  L1_2 = HasModelLoaded
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if L1_2 then
    return A0_2
  end
  L1_2 = RequestModel
  L2_2 = A0_2
  L1_2(L2_2)
  repeat
    L1_2 = Wait
    L2_2 = 0
    L1_2(L2_2)
    L1_2 = HasModelLoaded
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
  until L1_2
  return A0_2
end
L16_1.requestModel = L17_1
L16_1 = Ok
function L17_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L2_2 = GetGamePool
  L3_2 = "CObject"
  L2_2 = L2_2(L3_2)
  L3_2 = nil
  L4_2 = nil
  if not A1_2 then
    A1_2 = 2.0
  end
  L5_2 = 1
  L6_2 = #L2_2
  L7_2 = 1
  for L8_2 = L5_2, L6_2, L7_2 do
    L9_2 = L2_2[L8_2]
    L10_2 = GetEntityCoords
    L11_2 = L9_2
    L10_2 = L10_2(L11_2)
    L11_2 = A0_2 - L10_2
    L11_2 = #L11_2
    if A1_2 > L11_2 then
      A1_2 = L11_2
      L3_2 = L9_2
      L4_2 = L10_2
    end
  end
  L5_2 = L3_2
  L6_2 = L4_2
  return L5_2, L6_2
end
L16_1.getClosestObject = L17_1
if L0_1 then
  L16_1 = {}
  L17_1 = false
  L18_1 = SetTimeout
  L19_1 = 1000
  function L20_1()
    local L0_2, L1_2, L2_2, L3_2
    L0_2 = true
    L17_1 = L0_2
    L0_2 = TriggerClientEvent
    L1_2 = "chat:addSuggestions"
    L2_2 = -1
    L3_2 = L16_1
    L0_2(L1_2, L2_2, L3_2)
  end
  L18_1(L19_1, L20_1)
  L18_1 = AddEventHandler
  L19_1 = "playerJoining"
  function L20_1()
    local L0_2, L1_2, L2_2, L3_2
    L0_2 = TriggerClientEvent
    L1_2 = "chat:addSuggestions"
    L2_2 = source
    L3_2 = L16_1
    L0_2(L1_2, L2_2, L3_2)
  end
  L18_1(L19_1, L20_1)
  L18_1 = Ok
  function L19_1(A0_2, A1_2, A2_2, ...)
    local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2
    L3_2 = nil
    L4_2 = nil
    if A1_2 then
      L3_2 = A1_2.restricted
      L4_2 = A1_2.params
    end
    L5_2 = type
    L6_2 = L3_2
    L5_2 = L5_2(L6_2)
    if "table" == L5_2 then
      L5_2 = ipairs
      L6_2 = L3_2
      L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
      for L9_2, L10_2 in L5_2, L6_2, L7_2, L8_2 do
        L11_2 = IsPrincipalAceAllowed
        L12_2 = L10_2
        L13_2 = "command."
        L14_2 = A0_2
        L13_2 = L13_2 .. L14_2
        L11_2 = L11_2(L12_2, L13_2)
        if not L11_2 then
          L11_2 = ExecuteCommand
          L12_2 = "add_ace "
          L13_2 = L10_2
          L14_2 = " command."
          L15_2 = A0_2
          L16_2 = " allow"
          L12_2 = L12_2 .. L13_2 .. L14_2 .. L15_2 .. L16_2
          L11_2(L12_2)
        end
      end
    end
    if L4_2 then
      L5_2 = 1
      L6_2 = #L4_2
      L7_2 = 1
      for L8_2 = L5_2, L6_2, L7_2 do
        L9_2 = L4_2[L8_2]
        L10_2 = L9_2.type
        if L10_2 then
          L10_2 = L9_2.help
          if L10_2 then
            L10_2 = "%s (type: %s)"
            L11_2 = L10_2
            L10_2 = L10_2.format
            L12_2 = L9_2.help
            L13_2 = L9_2.type
            L10_2 = L10_2(L11_2, L12_2, L13_2)
            if L10_2 then
              goto lbl_59
            end
          end
          L10_2 = "(type: %s)"
          L11_2 = L10_2
          L10_2 = L10_2.format
          L12_2 = L9_2.type
          L10_2 = L10_2(L11_2, L12_2)
          ::lbl_59::
          L9_2.help = L10_2
        end
      end
    end
    L5_2 = type
    L6_2 = A0_2
    L5_2 = L5_2(L6_2)
    if "table" ~= L5_2 then
      L5_2 = {}
      L6_2 = A0_2
      L5_2[1] = L6_2
      if L5_2 then
        goto lbl_73
      end
    end
    L5_2 = A0_2
    ::lbl_73::
    L6_2 = #L5_2
    L7_2 = L16_1
    L7_2 = #L7_2
    function L8_2(A0_3, A1_3, A2_3)
      local L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
      L3_3 = L10_1
      L4_3 = A0_3
      L5_3 = A1_3
      L6_3 = A2_3
      L7_3 = L4_2
      L3_3 = L3_3(L4_3, L5_3, L6_3, L7_3)
      A1_3 = L3_3
      if not A1_3 then
        return
      end
      L3_3 = pcall
      L4_3 = A2_2
      L5_3 = A0_3
      L6_3 = A1_3
      L7_3 = A2_3
      L3_3, L4_3 = L3_3(L4_3, L5_3, L6_3, L7_3)
      if not L3_3 then
        L5_3 = Citizen
        L5_3 = L5_3.Trace
        L6_3 = [[
^1command '%s' failed to execute!
%s]]
        L7_3 = L6_3
        L6_3 = L6_3.format
        L8_3 = string
        L8_3 = L8_3.strsplit
        L9_3 = " "
        L10_3 = A2_3
        L8_3 = L8_3(L9_3, L10_3)
        if not L8_3 then
          L8_3 = A2_3
        end
        L9_3 = L4_3
        L6_3, L7_3, L8_3, L9_3, L10_3 = L6_3(L7_3, L8_3, L9_3)
        L5_3(L6_3, L7_3, L8_3, L9_3, L10_3)
      end
    end
    L9_2 = 1
    L10_2 = L6_2
    L11_2 = 1
    for L12_2 = L9_2, L10_2, L11_2 do
      L7_2 = L7_2 + 1
      A0_2 = L5_2[L12_2]
      L13_2 = RegisterCommand
      L14_2 = A0_2
      L15_2 = L8_2
      if L3_2 then
        L16_2 = true
        if L16_2 then
          goto lbl_93
        end
      end
      L16_2 = false
      ::lbl_93::
      L13_2(L14_2, L15_2, L16_2)
      if A1_2 then
        L13_2 = "/%s"
        L14_2 = L13_2
        L13_2 = L13_2.format
        L15_2 = A0_2
        L13_2 = L13_2(L14_2, L15_2)
        A1_2.name = L13_2
        A1_2.restricted = nil
        L13_2 = L16_1
        L13_2[L7_2] = A1_2
        if L12_2 ~= L6_2 and 1 ~= L6_2 then
          L13_2 = table
          L13_2 = L13_2.clone
          L14_2 = A1_2
          L13_2 = L13_2(L14_2)
          A1_2 = L13_2
        end
        L13_2 = L17_1
        if L13_2 then
          L13_2 = TriggerClientEvent
          L14_2 = "chat:addSuggestions"
          L15_2 = -1
          L16_2 = A1_2
          L13_2(L14_2, L15_2, L16_2)
        end
      end
    end
  end
  L18_1.addCommand = L19_1
else
  L16_1 = {}
  L17_1 = {}
  L18_1 = GetConvarInt
  L19_1 = "ox:callbackTimeout"
  L20_1 = 300000
  L18_1 = L18_1(L19_1, L20_1)
  L19_1 = RegisterNetEvent
  L21_1 = L3_1
  L20_1 = L3_1.format
  L22_1 = L1_1
  L20_1 = L20_1(L21_1, L22_1)
  function L21_1(A0_2, ...)
    local L1_2, L2_2, L3_2
    L1_2 = source
    if "" == L1_2 then
      return
    end
    L1_2 = L16_1
    L1_2 = L1_2[A0_2]
    if not L1_2 then
      return
    end
    L2_2 = L16_1
    L2_2[A0_2] = nil
    L2_2 = L1_2
    L3_2 = ...
    L2_2(L3_2)
  end
  L19_1(L20_1, L21_1)
  function L19_1(A0_2, A1_2)
    local L2_2, L3_2, L4_2
    if A1_2 then
      L2_2 = type
      L3_2 = A1_2
      L2_2 = L2_2(L3_2)
      if "number" == L2_2 and A1_2 > 0 then
        L2_2 = GetGameTimer
        L2_2 = L2_2()
        L3_2 = L17_1
        L3_2 = L3_2[A0_2]
        if not L3_2 then
          L3_2 = 0
        end
        if L2_2 < L3_2 then
          L3_2 = false
          return L3_2
        end
        L3_2 = L17_1
        L4_2 = L2_2 + A1_2
        L3_2[A0_2] = L4_2
      end
    end
    L2_2 = true
    return L2_2
  end
  function L20_1(A0_2, A1_2, A2_2, ...)
    local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
    L3_2 = L19_1
    L4_2 = A0_2
    L5_2 = A1_2
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 then
      return
    end
    L3_2 = nil
    repeat
      L4_2 = "%s:%s"
      L5_2 = L4_2
      L4_2 = L4_2.format
      L6_2 = A0_2
      L7_2 = math
      L7_2 = L7_2.random
      L8_2 = 0
      L9_2 = 100000
      L7_2, L8_2, L9_2 = L7_2(L8_2, L9_2)
      L4_2 = L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
      L3_2 = L4_2
      L4_2 = L16_1
      L4_2 = L4_2[L3_2]
    until not L4_2
    L4_2 = TriggerServerEvent
    L5_2 = L3_1
    L6_2 = L5_2
    L5_2 = L5_2.format
    L7_2 = A0_2
    L5_2 = L5_2(L6_2, L7_2)
    L6_2 = L1_1
    L7_2 = L3_2
    L8_2, L9_2 = ...
    L4_2(L5_2, L6_2, L7_2, L8_2, L9_2)
    L4_2 = promise
    L4_2 = L4_2.new
    L4_2 = not A2_2 and L4_2
    L5_2 = L16_1
    function L6_2(A0_3, ...)
      local L1_3, L2_3, L3_3
      if "invalid_callback" == A0_3 then
        L1_3 = "callback '%s' does not exist"
        L2_3 = L1_3
        L1_3 = L1_3.format
        L3_3 = A0_2
        L1_3 = L1_3(L2_3, L3_3)
        A0_3 = L1_3
        L1_3 = L4_2
        if L1_3 then
          L1_3 = L4_2
          L2_3 = L1_3
          L1_3 = L1_3.reject
          L3_3 = A0_3
          L1_3 = L1_3(L2_3, L3_3)
          if L1_3 then
            goto lbl_21
          end
        end
        L1_3 = error
        L2_3 = A0_3
        L1_3 = L1_3(L2_3)
        ::lbl_21::
        return L1_3
      end
      L1_3 = {}
      L2_3 = A0_3
      L3_3 = ...
      L1_3[1] = L2_3
      L1_3[2] = L3_3
      A0_3 = L1_3
      L1_3 = L4_2
      if L1_3 then
        L1_3 = L4_2
        L2_3 = L1_3
        L1_3 = L1_3.resolve
        L3_3 = A0_3
        return L1_3(L2_3, L3_3)
      end
      L1_3 = A2_2
      if L1_3 then
        L1_3 = A2_2
        L2_3 = table
        L2_3 = L2_3.unpack
        L3_3 = A0_3
        L2_3, L3_3 = L2_3(L3_3)
        L1_3(L2_3, L3_3)
      end
    end
    L5_2[L3_2] = L6_2
    if L4_2 then
      L5_2 = SetTimeout
      L6_2 = L18_1
      function L7_2()
        local L0_3, L1_3, L2_3, L3_3, L4_3
        L0_3 = L4_2
        L1_3 = L0_3
        L0_3 = L0_3.reject
        L2_3 = "callback event '%s' timed out"
        L3_3 = L2_3
        L2_3 = L2_3.format
        L4_3 = L3_2
        L2_3, L3_3, L4_3 = L2_3(L3_3, L4_3)
        L0_3(L1_3, L2_3, L3_3, L4_3)
      end
      L5_2(L6_2, L7_2)
      L5_2 = table
      L5_2 = L5_2.unpack
      L6_2 = Citizen
      L6_2 = L6_2.Await
      L7_2 = L4_2
      L6_2, L7_2, L8_2, L9_2 = L6_2(L7_2)
      return L5_2(L6_2, L7_2, L8_2, L9_2)
    end
  end
  function L21_1(A0_2, A1_2, A2_2, ...)
    local L3_2, L4_2, L5_2, L6_2, L7_2
    L3_2 = L20_1
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = A2_2
    L7_2 = ...
    return L3_2(L4_2, L5_2, L6_2, L7_2)
  end
  ServerCallbackAsync = L21_1
  function L21_1(A0_2, A1_2, ...)
    local L2_2, L3_2, L4_2, L5_2, L6_2
    L2_2 = L20_1
    L3_2 = A0_2
    L4_2 = A1_2
    L5_2 = false
    L6_2 = ...
    return L2_2(L3_2, L4_2, L5_2, L6_2)
  end
  ServerCallbackSync = L21_1
  L21_1 = PlayerId
  L21_1 = L21_1()
  CachedPlayerId = L21_1
  L21_1 = GetPlayerServerId
  L22_1 = PlayerId
  L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1 = L22_1()
  L21_1 = L21_1(L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1)
  CachedServerId = L21_1
  L21_1 = GetEntityCoords
  L22_1 = PlayerPedId
  L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1 = L22_1()
  L21_1 = L21_1(L22_1, L23_1, L24_1, L25_1, L26_1, L27_1, L28_1, L29_1, L30_1)
  CachedCoords = L21_1
  L21_1 = {}
  L22_1 = {}
  L23_1 = 0
  L24_1 = nil
  L25_1 = nil
  function L26_1(A0_2)
    local L1_2, L2_2
    L1_2 = L24_1
    if L1_2 then
      L1_2 = L1_2.id
    end
    L2_2 = A0_2.id
    if L1_2 == L2_2 then
      L1_2 = nil
      L24_1 = L1_2
    end
    L2_2 = A0_2.id
    L1_2 = L21_1
    L1_2[L2_2] = nil
  end
  L27_1 = CreateThread
  function L28_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
    while true do
      L0_2 = L23_1
      if 0 ~= L0_2 then
        L0_2 = table
        L0_2 = L0_2.wipe
        L1_2 = L22_1
        L0_2(L1_2)
        L0_2 = 0
        L23_1 = L0_2
      end
      L0_2 = GetEntityCoords
      L1_2 = PlayerPedId
      L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = L1_2()
      L0_2 = L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2)
      CachedCoords = L0_2
      L1_2 = L24_1
      if L1_2 then
        L1_2 = L24_1.coords
        L1_2 = L0_2 - L1_2
        L1_2 = #L1_2
        L2_2 = L24_1.distance
        if L1_2 > L2_2 then
          L1_2 = nil
          L24_1 = L1_2
        end
      end
      L1_2 = pairs
      L2_2 = L21_1
      L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
      for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
        L7_2 = L6_2.coords
        L7_2 = L0_2 - L7_2
        L7_2 = #L7_2
        L8_2 = L6_2.distance
        if L7_2 <= L8_2 then
          L6_2.currentDistance = L7_2
          L8_2 = L24_1
          if L8_2 then
            L8_2 = L24_1.currentDistance
            if L7_2 < L8_2 then
              L24_1.isClosest = nil
              L6_2.isClosest = true
              L24_1 = L6_2
            end
          else
            L8_2 = L6_2.distance
            if L7_2 < L8_2 then
              L6_2.isClosest = true
              L24_1 = L6_2
            end
          end
          L8_2 = L6_2.nearby
          if L8_2 then
            L8_2 = L23_1
            L8_2 = L8_2 + 1
            L23_1 = L8_2
            L9_2 = L23_1
            L8_2 = L22_1
            L8_2[L9_2] = L6_2
          end
          L8_2 = L6_2.onEnter
          if L8_2 then
            L8_2 = L6_2.inside
            if not L8_2 then
              L6_2.inside = true
              L9_2 = L6_2
              L8_2 = L6_2.onEnter
              L8_2(L9_2)
            end
          end
        else
          L8_2 = L6_2.currentDistance
          if L8_2 then
            L8_2 = L6_2.onExit
            if L8_2 then
              L9_2 = L6_2
              L8_2 = L6_2.onExit
              L8_2(L9_2)
            end
            L6_2.inside = nil
            L6_2.currentDistance = nil
          end
        end
      end
      L1_2 = L25_1
      if not L1_2 then
        L1_2 = L23_1
        if 0 ~= L1_2 then
          L1_2 = SetInterval
          function L2_2()
            local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3
            L0_3 = 1
            L1_3 = L23_1
            L2_3 = 1
            for L3_3 = L0_3, L1_3, L2_3 do
              L4_3 = L22_1
              L4_3 = L4_3[L3_3]
              if L4_3 then
                L6_3 = L4_3
                L5_3 = L4_3.nearby
                L5_3(L6_3)
              end
            end
          end
          L1_2 = L1_2(L2_2)
          L25_1 = L1_2
        end
      else
        L1_2 = L23_1
        if 0 == L1_2 then
          L1_2 = ClearInterval
          L2_2 = L25_1
          L1_2 = L1_2(L2_2)
          L25_1 = L1_2
        end
      end
      L1_2 = Wait
      L2_2 = 300
      L1_2(L2_2)
    end
  end
  L27_1(L28_1)
  function L27_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2
    L1_2 = type
    L2_2 = A0_2
    L1_2 = L1_2(L2_2)
    if "vector3" ~= L1_2 then
      if "table" == L1_2 or "vector4" == L1_2 then
        L2_2 = vec3
        L3_2 = A0_2[1]
        if not L3_2 then
          L3_2 = A0_2.x
        end
        L4_2 = A0_2[2]
        if not L4_2 then
          L4_2 = A0_2.y
        end
        L5_2 = A0_2[3]
        if not L5_2 then
          L5_2 = A0_2.z
        end
        return L2_2(L3_2, L4_2, L5_2)
      end
      L2_2 = error
      L3_2 = "expected type 'vector3' or 'table' (received %s)"
      L4_2 = L3_2
      L3_2 = L3_2.format
      L5_2 = L1_2
      L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
      L2_2(L3_2, L4_2, L5_2)
    end
    return A0_2
  end
  L28_1 = Ok
  L29_1 = {}
  function L30_1(...)
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
    L0_2 = {}
    L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2 = ...
    L0_2[1] = L1_2
    L0_2[2] = L2_2
    L0_2[3] = L3_2
    L0_2[4] = L4_2
    L0_2[5] = L5_2
    L0_2[6] = L6_2
    L0_2[7] = L7_2
    L0_2[8] = L8_2
    L0_2[9] = L9_2
    L1_2 = L21_1
    L1_2 = #L1_2
    L1_2 = L1_2 + 1
    L2_2 = nil
    L3_2 = type
    L4_2 = L0_2[1]
    L3_2 = L3_2(L4_2)
    if "table" == L3_2 then
      L2_2 = L0_2[1]
      L2_2.id = L1_2
      L3_2 = L26_1
      L2_2.remove = L3_2
    else
      L3_2 = {}
      L3_2.id = L1_2
      L4_2 = L0_2[1]
      L3_2.coords = L4_2
      L4_2 = L26_1
      L3_2.remove = L4_2
      L2_2 = L3_2
    end
    L3_2 = L27_1
    L4_2 = L2_2.coords
    L3_2 = L3_2(L4_2)
    L2_2.coords = L3_2
    L3_2 = L2_2.distance
    if not L3_2 then
      L3_2 = L0_2[2]
    end
    L2_2.distance = L3_2
    L3_2 = L0_2[3]
    if L3_2 then
      L3_2 = pairs
      L4_2 = L0_2[3]
      L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2)
      for L7_2, L8_2 in L3_2, L4_2, L5_2, L6_2 do
        L2_2[L7_2] = L8_2
      end
    end
    L3_2 = L21_1
    L3_2[L1_2] = L2_2
    return L2_2
  end
  L29_1.new = L30_1
  function L30_1()
    local L0_2, L1_2
    L0_2 = L21_1
    return L0_2
  end
  L29_1.getAllPoints = L30_1
  function L30_1()
    local L0_2, L1_2
    L0_2 = L22_1
    return L0_2
  end
  L29_1.getNearbyPoints = L30_1
  function L30_1()
    local L0_2, L1_2
    L0_2 = L24_1
    return L0_2
  end
  L29_1.getClosestPoint = L30_1
  L28_1.points = L29_1
  L28_1 = Ok
  function L29_1(A0_2, A1_2, A2_2)
    local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
    L3_2 = GetActivePlayers
    L3_2 = L3_2()
    L4_2 = nil
    L5_2 = nil
    L6_2 = nil
    if not A1_2 then
      A1_2 = 2.0
    end
    L7_2 = 1
    L8_2 = #L3_2
    L9_2 = 1
    for L10_2 = L7_2, L8_2, L9_2 do
      L11_2 = L3_2[L10_2]
      L12_2 = CachedPlayerId
      if L11_2 ~= L12_2 or A2_2 then
        L12_2 = GetPlayerPed
        L13_2 = L11_2
        L12_2 = L12_2(L13_2)
        L13_2 = GetEntityCoords
        L14_2 = L12_2
        L13_2 = L13_2(L14_2)
        L14_2 = A0_2 - L13_2
        L14_2 = #L14_2
        if A1_2 > L14_2 then
          A1_2 = L14_2
          L4_2 = L11_2
          L5_2 = L12_2
          L6_2 = L13_2
        end
      end
    end
    L7_2 = L4_2
    L8_2 = L5_2
    L9_2 = L6_2
    return L7_2, L8_2, L9_2
  end
  L28_1.getClosestPlayer = L29_1
end
L16_1 = {}
function L17_1(A0_2, A1_2, ...)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  if not A1_2 then
    A1_2 = 0
  end
  L2_2 = type
  L3_2 = A1_2
  L2_2 = L2_2(L3_2)
  if "number" ~= L2_2 then
    L2_2 = error
    L3_2 = "Interval must be a number. Received %s"
    L4_2 = L3_2
    L3_2 = L3_2.format
    L5_2 = json
    L5_2 = L5_2.encode
    L6_2 = A1_2
    L5_2, L6_2 = L5_2(L6_2)
    L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2, L5_2, L6_2)
    return L2_2(L3_2, L4_2, L5_2, L6_2)
  end
  L2_2 = type
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if "number" == L2_2 then
    L3_2 = L16_1
    L3_2 = L3_2[A0_2]
    if L3_2 then
      L3_2 = L16_1
      L4_2 = A1_2 or L4_2
      if not A1_2 then
        L4_2 = 0
      end
      L3_2[A0_2] = L4_2
      return
    end
  end
  if "function" ~= L2_2 then
    L3_2 = error
    L4_2 = "Callback must be a function. Received %s"
    L5_2 = L4_2
    L4_2 = L4_2.format
    L6_2 = L2_2
    L4_2, L5_2, L6_2 = L4_2(L5_2, L6_2)
    return L3_2(L4_2, L5_2, L6_2)
  end
  L3_2 = {}
  L4_2, L5_2, L6_2 = ...
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L3_2[3] = L6_2
  L4_2 = nil
  L5_2 = Citizen
  L5_2 = L5_2.CreateThreadNow
  function L6_2(A0_3)
    local L1_3, L2_3, L3_3
    L4_2 = A0_3
    L2_3 = L4_2
    L1_3 = L16_1
    L3_3 = A1_2
    if not L3_3 then
      L3_3 = 0
    end
    L1_3[L2_3] = L3_3
    repeat
      L2_3 = L4_2
      L1_3 = L16_1
      L1_3 = L1_3[L2_3]
      A1_2 = L1_3
      L1_3 = Wait
      L2_3 = A1_2
      L1_3(L2_3)
      L1_3 = A0_2
      L2_3 = table
      L2_3 = L2_3.unpack
      L3_3 = L3_2
      L2_3, L3_3 = L2_3(L3_3)
      L1_3(L2_3, L3_3)
      L1_3 = A1_2
    until L1_3 < 0
    L2_3 = L4_2
    L1_3 = L16_1
    L1_3[L2_3] = nil
  end
  L5_2(L6_2)
  return L4_2
end
SetInterval = L17_1
function L17_1(A0_2)
  local L1_2, L2_2
  L1_2 = type
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  if "number" ~= L1_2 then
    return
  else
    L1_2 = L16_1
    L1_2 = L1_2[A0_2]
    if not L1_2 then
      return
    end
  end
  L1_2 = L16_1
  L1_2[A0_2] = -1
end
ClearInterval = L17_1
