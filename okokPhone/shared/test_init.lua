local L0_1, L1_1, L2_1, L3_1
function L0_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
  L0_2 = print
  L1_2 = "=== Starting okokPhone Initialization Tests ==="
  L0_2(L1_2)
  L0_2 = _G
  L0_2.IsDev = true
  L0_2 = _G
  L0_2 = L0_2.GetCurrentResourceName
  if not L0_2 then
    L0_2 = _G
    function L1_2()
      local L0_3, L1_3
      L0_3 = "okokPhone"
      return L0_3
    end
    L0_2.GetCurrentResourceName = L1_2
  end
  L0_2 = _G
  L0_2 = L0_2.GetResourceMetadata
  if not L0_2 then
    L0_2 = _G
    function L1_2(A0_3, A1_3)
      local L2_3
      L2_3 = "true"
      return L2_3
    end
    L0_2.GetResourceMetadata = L1_2
  end
  L0_2 = _G
  L0_2 = L0_2.IsDuplicityVersion
  if not L0_2 then
    L0_2 = _G
    function L1_2()
      local L0_3, L1_3
      L0_3 = true
      return L0_3
    end
    L0_2.IsDuplicityVersion = L1_2
  end
  L0_2 = _G
  L0_2 = L0_2.LoadJson
  if not L0_2 then
    L0_2 = _G
    function L1_2(A0_3)
      local L1_3
      L1_3 = {}
      return L1_3
    end
    L0_2.LoadJson = L1_2
  end
  L0_2 = _G
  L0_2 = L0_2.GetResourceState
  if not L0_2 then
    L0_2 = _G
    function L1_2(A0_3)
      local L1_3
      L1_3 = "started"
      return L1_3
    end
    L0_2.GetResourceState = L1_2
  end
  L0_2 = _G
  L0_2 = L0_2.GetConvar
  if not L0_2 then
    L0_2 = _G
    function L1_2(A0_3, A1_3)
      local L2_3
      L2_3 = "on"
      return L2_3
    end
    L0_2.GetConvar = L1_2
  end
  L0_2 = _G
  L0_2 = L0_2.Wait
  if not L0_2 then
    L0_2 = _G
    function L1_2(A0_3)
      local L1_3
    end
    L0_2.Wait = L1_2
  end
  L0_2 = _G
  L0_2 = L0_2.AddEventHandler
  if not L0_2 then
    L0_2 = _G
    function L1_2(A0_3, A1_3)
    end
    L0_2.AddEventHandler = L1_2
  end
  L0_2 = _G
  L0_2 = L0_2.TriggerClientEvent
  if not L0_2 then
    L0_2 = _G
    function L1_2(A0_3, A1_3, A2_3)
    end
    L0_2.TriggerClientEvent = L1_2
  end
  L0_2 = _G
  L0_2 = L0_2.exports
  if not L0_2 then
    L0_2 = _G
    L1_2 = setmetatable
    L2_2 = {}
    L3_2 = {}
    function L4_2(A0_3, A1_3)
      local L2_3, L3_3, L4_3, L5_3
      L2_3 = setmetatable
      L3_3 = {}
      L4_3 = {}
      function L5_3(A0_4, A1_4)
        local L2_4
        function L2_4()
          local L0_5, L1_5
          L0_5 = true
          return L0_5
        end
        return L2_4
      end
      L4_3.__index = L5_3
      return L2_3(L3_3, L4_3)
    end
    L3_2.__index = L4_2
    L1_2 = L1_2(L2_2, L3_2)
    L0_2.exports = L1_2
  end
  L0_2 = _G
  L0_2 = L0_2.json
  if not L0_2 then
    L0_2 = _G
    L1_2 = {}
    function L2_2(A0_3, A1_3)
      local L2_3
      L2_3 = "json_encoded_data"
      return L2_3
    end
    L1_2.encode = L2_2
    L0_2.json = L1_2
  end
  L0_2 = _G
  L0_2 = L0_2.Ok
  if not L0_2 then
    L0_2 = _G
    L1_2 = {}
    L2_2 = {}
    function L3_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = print
      L2_3 = "ERROR:"
      L3_3 = A0_3
      L1_3(L2_3, L3_3)
    end
    L2_2.error = L3_2
    function L3_2(A0_3)
      local L1_3, L2_3, L3_3
      L1_3 = print
      L2_3 = "WARNING:"
      L3_3 = A0_3
      L1_3(L2_3, L3_3)
    end
    L2_2.warning = L3_2
    L1_2.print = L2_2
    L0_2.Ok = L1_2
  end
  L0_2 = "shared/init.lua"
  L1_2 = LoadResourceFile
  L2_2 = GetCurrentResourceName
  L2_2 = L2_2()
  L3_2 = L0_2
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = print
    L3_2 = "ERROR: Could not open init.lua file at path: "
    L4_2 = L0_2
    L3_2 = L3_2 .. L4_2
    L2_2(L3_2)
    L2_2 = false
    return L2_2
  end
  L2_2 = print
  L3_2 = [[

=== Verification Tests ===]]
  L2_2(L3_2)
  L2_2 = {}
  L3_2 = {}
  L4_2 = "OkPhone namespace exists"
  function L5_2()
    local L0_3, L1_3
    L0_3 = type
    L1_3 = OkPhone
    L0_3 = L0_3(L1_3)
    L0_3 = "table" == L0_3
    return L0_3
  end
  L3_2[1] = L4_2
  L3_2[2] = L5_2
  L4_2 = {}
  L5_2 = "OkPhone.Config exists"
  function L6_2()
    local L0_3, L1_3
    L0_3 = type
    L1_3 = OkPhone
    L1_3 = L1_3.Config
    L0_3 = L0_3(L1_3)
    L0_3 = "table" == L0_3
    return L0_3
  end
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L5_2 = {}
  L6_2 = "OkPhone.Utils exists"
  function L7_2()
    local L0_3, L1_3
    L0_3 = type
    L1_3 = OkPhone
    L1_3 = L1_3.Utils
    L0_3 = L0_3(L1_3)
    L0_3 = "table" == L0_3
    return L0_3
  end
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L6_2 = {}
  L7_2 = "OkPhone.Framework exists"
  function L8_2()
    local L0_3, L1_3
    L0_3 = type
    L1_3 = OkPhone
    L1_3 = L1_3.Framework
    L0_3 = L0_3(L1_3)
    L0_3 = "table" == L0_3
    return L0_3
  end
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L7_2 = {}
  L8_2 = "OkPhone.Testing exists"
  function L9_2()
    local L0_3, L1_3
    L0_3 = type
    L1_3 = OkPhone
    L1_3 = L1_3.Testing
    L0_3 = L0_3(L1_3)
    L0_3 = "table" == L0_3
    return L0_3
  end
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L8_2 = {}
  L9_2 = "OkPhone.Debug exists"
  function L10_2()
    local L0_3, L1_3
    L0_3 = type
    L1_3 = OkPhone
    L1_3 = L1_3.Debug
    L0_3 = L0_3(L1_3)
    L0_3 = "table" == L0_3
    return L0_3
  end
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L9_2 = {}
  L10_2 = "OkPhone.Testing.test function exists"
  function L11_2()
    local L0_3, L1_3
    L0_3 = type
    L1_3 = OkPhone
    L1_3 = L1_3.Testing
    L1_3 = L1_3.test
    L0_3 = L0_3(L1_3)
    L0_3 = "function" == L0_3
    return L0_3
  end
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L10_2 = {}
  L11_2 = "OkPhone.Testing.printResults function exists"
  function L12_2()
    local L0_3, L1_3
    L0_3 = type
    L1_3 = OkPhone
    L1_3 = L1_3.Testing
    L1_3 = L1_3.printResults
    L0_3 = L0_3(L1_3)
    L0_3 = "function" == L0_3
    return L0_3
  end
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L11_2 = {}
  L12_2 = "OkPhone.Debug.log function exists"
  function L13_2()
    local L0_3, L1_3
    L0_3 = type
    L1_3 = OkPhone
    L1_3 = L1_3.Debug
    L1_3 = L1_3.log
    L0_3 = L0_3(L1_3)
    L0_3 = "function" == L0_3
    return L0_3
  end
  L11_2[1] = L12_2
  L11_2[2] = L13_2
  L12_2 = {}
  L13_2 = "Config is loaded"
  function L14_2()
    local L0_3, L1_3
    L0_3 = type
    L1_3 = Config
    L0_3 = L0_3(L1_3)
    L0_3 = "table" == L0_3
    return L0_3
  end
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L13_2 = {}
  L14_2 = "Locales is loaded"
  function L15_2()
    local L0_3, L1_3
    L0_3 = type
    L1_3 = Locales
    L0_3 = L0_3(L1_3)
    L0_3 = "table" == L0_3
    return L0_3
  end
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L14_2 = {}
  L15_2 = "Utility functions are defined"
  function L16_2()
    local L0_3, L1_3
    L0_3 = type
    L1_3 = hasExports
    L0_3 = L0_3(L1_3)
    L0_3 = "function" == L0_3
    return L0_3
  end
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L2_2[1] = L3_2
  L2_2[2] = L4_2
  L2_2[3] = L5_2
  L2_2[4] = L6_2
  L2_2[5] = L7_2
  L2_2[6] = L8_2
  L2_2[7] = L9_2
  L2_2[8] = L10_2
  L2_2[9] = L11_2
  L2_2[10] = L12_2
  L2_2[11] = L13_2
  L2_2[12] = L14_2
  L3_2 = 0
  L4_2 = 0
  L5_2 = ipairs
  L6_2 = L2_2
  L5_2, L6_2, L7_2, L8_2 = L5_2(L6_2)
  for L9_2, L10_2 in L5_2, L6_2, L7_2, L8_2 do
    L11_2 = L10_2[1]
    L12_2 = L10_2[2]
    L13_2 = pcall
    L14_2 = L12_2
    L13_2, L14_2 = L13_2(L14_2)
    L15_2 = L13_2 or L15_2
    if L13_2 then
      L15_2 = L14_2
    end
    if L15_2 then
      L16_2 = print
      L17_2 = "[PASS] "
      L18_2 = L11_2
      L17_2 = L17_2 .. L18_2
      L16_2(L17_2)
      L3_2 = L3_2 + 1
    else
      L16_2 = print
      L17_2 = "[FAIL] "
      L18_2 = L11_2
      L17_2 = L17_2 .. L18_2
      L16_2(L17_2)
      L4_2 = L4_2 + 1
    end
  end
  L5_2 = print
  L6_2 = [[

=== Test Summary ===]]
  L5_2(L6_2)
  L5_2 = print
  L6_2 = "Passed: "
  L7_2 = L3_2
  L6_2 = L6_2 .. L7_2
  L5_2(L6_2)
  L5_2 = print
  L6_2 = "Failed: "
  L7_2 = L4_2
  L6_2 = L6_2 .. L7_2
  L5_2(L6_2)
  L5_2 = print
  L6_2 = "Total: "
  L7_2 = L3_2 + L4_2
  L6_2 = L6_2 .. L7_2
  L5_2(L6_2)
  L5_2 = #L2_2
  L5_2 = L3_2 == L5_2
  return L5_2
end
L1_1 = L0_1
L1_1 = L1_1()
L2_1 = print
L3_1 = [[

=== Test Result ===]]
L2_1(L3_1)
L2_1 = print
if L1_1 then
  L3_1 = "All tests passed!"
  if L3_1 then
    goto lbl_15
  end
end
L3_1 = "Some tests failed!"
::lbl_15::
L2_1(L3_1)
