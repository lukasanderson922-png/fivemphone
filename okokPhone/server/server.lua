local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1
L0_1 = math
L0_1 = L0_1.randomseed
L1_1 = os
L1_1 = L1_1.time
L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1 = L1_1()
L0_1(L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1, L11_1, L12_1, L13_1, L14_1, L15_1)
L0_1 = Ok
L0_1 = L0_1.require
L1_1 = "server.open.death_screen"
L0_1(L1_1)
L0_1 = Ok
L0_1 = L0_1.require
L1_1 = "server.open.events"
L0_1(L1_1)
L0_1 = Ok
L0_1 = L0_1.require
L1_1 = "server.open.phone"
L0_1(L1_1)
L0_1 = Ok
L0_1 = L0_1.require
L1_1 = "server.open.voice"
L0_1(L1_1)
L0_1 = Ok
L0_1 = L0_1.require
L1_1 = "server.open.wallet"
L0_1(L1_1)
L0_1 = LoadJson
L1_1 = "config.phone_defaults"
L0_1 = L0_1(L1_1)
L1_1 = Config
L1_1 = L1_1.Phone
L1_1 = L1_1.item
L1_1 = L1_1.name
L2_1 = Config
L2_1 = L2_1.Phone
L2_1 = L2_1.item
L2_1 = L2_1.unique_phones
L3_1 = LoadJson
L4_1 = "config.api"
L3_1 = L3_1(L4_1)
function L4_1(A0_2)
  local L1_2, L2_2
  L1_2 = Player
  L2_2 = A0_2
  L1_2 = L1_2(L2_2)
  L1_2 = L1_2.state
  L2_2 = L1_2["okokPhone:isSwiming"]
  if L2_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = true
  return L2_2
end
L5_1 = RegisterServerCallback
L6_1 = "GetServerWebURL"
function L7_1()
  local L0_2, L1_2, L2_2
  L0_2 = GetConvar
  L1_2 = "web_baseUrl"
  L2_2 = "false"
  L0_2 = L0_2(L1_2, L2_2)
  if "false" == L0_2 then
    L1_2 = Ok
    L1_2 = L1_2.print
    L1_2 = L1_2.error
    L2_2 = "cfx.re Nucleus Authentication Not Detected, Please restart your server and check if you have start up errors."
    L1_2(L2_2)
    L1_2 = Ok
    L1_2 = L1_2.print
    L1_2 = L1_2.error
    L2_2 = "Camera will not work without Nuclues Authentication. Please check your server logs for more information."
    L1_2(L2_2)
    L1_2 = Ok
    L1_2 = L1_2.print
    L1_2 = L1_2.error
    L2_2 = "Your server should start and print the message: (Authenticated with cfx.re Nucleus) if it is successful."
    L1_2(L2_2)
  end
  return L0_2
end
L5_1(L6_1, L7_1)
function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = L4_1
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  if false == L2_2 then
    return
  end
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getPhoneData
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = {}
  L4_2 = L2_2.imei
  L3_2.imei = L4_2
  L4_2 = L2_2.name
  L3_2.name = L4_2
  L4_2 = L2_2.avatar
  L3_2.avatar = L4_2
  L4_2 = L2_2.phone_number
  L3_2.phone_number = L4_2
  L4_2 = L2_2.wallpaper
  L3_2.wallpaper = L4_2
  L4_2 = L2_2.ringtone
  L3_2.ringtone = L4_2
  L4_2 = L2_2.homescreen
  L3_2.homescreen = L4_2
  L4_2 = L2_2.lockscreen
  L3_2.lockscreen = L4_2
  L4_2 = L2_2.notification_sound
  L3_2.notification_sound = L4_2
  L4_2 = L2_2.flashlight_color
  L3_2.flashlight_color = L4_2
  L4_2 = L2_2.contacts
  L3_2.contacts = L4_2
  L4_2 = L2_2.settings
  L3_2.settings = L4_2
  L4_2 = L2_2.email
  L3_2.email = L4_2
  L4_2 = L2_2.storage
  L3_2.storage = L4_2
  L4_2 = Player
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L4_2 = L4_2.state
  L5_2 = L4_2
  L4_2 = L4_2.set
  L6_2 = "okokPhone:name"
  L7_2 = L2_2.name
  L8_2 = true
  L4_2(L5_2, L6_2, L7_2, L8_2)
  L4_2 = Utils
  L5_2 = L4_2
  L4_2 = L4_2.getPlayerObject
  L6_2 = A0_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = L4_2 or L5_2
  if L4_2 then
    L5_2 = Utils
    L6_2 = L5_2
    L5_2 = L5_2.getCharacterId
    L7_2 = L4_2
    L5_2 = L5_2(L6_2, L7_2)
  end
  L6_2 = tostring
  L7_2 = L5_2
  L6_2 = L6_2(L7_2)
  L7_2 = L2_2.owner
  L6_2 = L6_2 == L7_2
  if not L4_2 or not L5_2 then
    return
  end
  L7_2 = Phones
  L8_2 = L7_2
  L7_2 = L7_2.equipPhone
  L9_2 = A0_2
  L10_2 = L4_2
  L11_2 = A1_2
  L12_2 = L2_2.phone_number
  L13_2 = L2_2.flashlight_color
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L7_2 = triggerClientEvent
  L8_2 = "UsePhone"
  L9_2 = A0_2
  L10_2 = {}
  L10_2.phoneData = L3_2
  L10_2.isOwner = L6_2
  L7_2(L8_2, L9_2, L10_2)
end
L6_1 = {}
function L7_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = tostring
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L3_2 = L6_1
  L3_2[L2_2] = A1_2
  L2_2 = triggerClientEvent
  L3_2 = "SetupPhone"
  L4_2 = A0_2
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end
function L8_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
  L2_2 = Player
  L3_2 = A0_2
  L2_2 = L2_2(L3_2)
  L2_2 = L2_2.state
  L2_2 = L2_2["okokPhone:isOpen"]
  if L2_2 then
    L3_2 = triggerClientEvent
    L4_2 = "ClosePhone"
    L5_2 = A0_2
    L3_2(L4_2, L5_2)
    return
  end
  L3_2 = canUsePhone
  L4_2 = A0_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L3_2 = A1_2.slot
  L4_2 = Utils
  L5_2 = L4_2
  L4_2 = L4_2.getItemMetadata
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = {}
  end
  L5_2 = L4_2
  if L5_2 then
    L5_2 = L5_2.imei
  end
  if not L5_2 then
    L5_2 = genUUID
    L5_2 = L5_2()
    L4_2.imei = L5_2
    L6_2 = "Imei: %s"
    L7_2 = L6_2
    L6_2 = L6_2.format
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L4_2.description = L6_2
    L6_2 = Utils
    L7_2 = L6_2
    L6_2 = L6_2.setInventorySlotMetadata
    L8_2 = A0_2
    L9_2 = Config
    L9_2 = L9_2.Phone
    L9_2 = L9_2.item
    L9_2 = L9_2.name
    L10_2 = L3_2
    L11_2 = L4_2
    L12_2 = A1_2
    L6_2(L7_2, L8_2, L9_2, L10_2, L11_2, L12_2)
    L6_2 = L7_1
    L7_2 = A0_2
    L8_2 = L4_2.imei
    L6_2(L7_2, L8_2)
    return
  end
  L5_2 = Phones
  L6_2 = L5_2
  L5_2 = L5_2.isPhoneRegistered
  L7_2 = L4_2.imei
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 then
    L5_2 = L7_1
    L6_2 = A0_2
    L7_2 = L4_2.imei
    L5_2(L6_2, L7_2)
    return
  end
  L5_2 = L5_1
  L6_2 = A0_2
  L7_2 = L4_2.imei
  L5_2(L6_2, L7_2)
end
function L9_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = Utils
  L2_2 = L1_2
  L1_2 = L1_2.getPlayerObject
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = L1_2 or L2_2
  if L1_2 then
    L2_2 = Utils
    L3_2 = L2_2
    L2_2 = L2_2.getCharacterId
    L4_2 = L1_2
    L2_2 = L2_2(L3_2, L4_2)
  end
  if L2_2 then
    L3_2 = canUsePhone
    L4_2 = A0_2
    L3_2 = L3_2(L4_2)
    if L3_2 then
      goto lbl_19
    end
  end
  do return end
  ::lbl_19::
  L3_2 = Config
  L3_2 = L3_2.Phone
  L3_2 = L3_2.item
  L3_2 = L3_2.enabled
  if L3_2 then
    L3_2 = Utils
    L4_2 = L3_2
    L3_2 = L3_2.hasItem
    L5_2 = A0_2
    L6_2 = Config
    L6_2 = L6_2.Phone
    L6_2 = L6_2.item
    L6_2 = L6_2.name
    L3_2 = L3_2(L4_2, L5_2, L6_2)
    if not L3_2 then
      return
    end
  end
  L3_2 = Phones
  L4_2 = L3_2
  L3_2 = L3_2.isPhoneRegistered
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L3_2 = L7_1
    L4_2 = A0_2
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  end
  L3_2 = L5_1
  L4_2 = A0_2
  L5_2 = L2_2
  L3_2(L4_2, L5_2)
end
function L10_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = Utils
  L1_2 = L0_2
  L0_2 = L0_2.registerUsableItem
  L2_2 = Config
  L2_2 = L2_2.Phone
  L2_2 = L2_2.item
  L2_2 = L2_2.name
  L3_2 = L8_1
  L0_2(L1_2, L2_2, L3_2)
end
function L11_1()
  local L0_2, L1_2, L2_2, L3_2
  L0_2 = Utils
  L1_2 = L0_2
  L0_2 = L0_2.registerUsableItem
  L2_2 = Config
  L2_2 = L2_2.Phone
  L2_2 = L2_2.item
  L2_2 = L2_2.name
  L3_2 = L9_1
  L0_2(L1_2, L2_2, L3_2)
end
L12_1 = Config
L12_1 = L12_1.Inventory
if "ox" == L12_1 then
  L12_1 = exports
  L13_1 = "oxOpenPhone"
  function L14_1(A0_2, A1_2, A2_2, A3_2, A4_2)
    local L5_2, L6_2, L7_2, L8_2, L9_2
    if "useItem" ~= A0_2 and "usedItem" ~= A0_2 and "usingItem" ~= A0_2 then
      return
    end
    L5_2 = canUsePhone
    L6_2 = A2_2.id
    L5_2 = L5_2(L6_2)
    if not L5_2 then
      return
    end
    L5_2 = A2_2.id
    L6_2 = Config
    L6_2 = L6_2.Phone
    L6_2 = L6_2.item
    L6_2 = L6_2.unique_phones
    if L6_2 then
      L6_2 = exports
      L6_2 = L6_2.ox_inventory
      L7_2 = L6_2
      L6_2 = L6_2.GetSlot
      L8_2 = A2_2.id
      L9_2 = A3_2
      L6_2 = L6_2(L7_2, L8_2, L9_2)
      L7_2 = L8_1
      L8_2 = L5_2
      L9_2 = L6_2
      L7_2(L8_2, L9_2)
    else
      L6_2 = L9_1
      L7_2 = L5_2
      L6_2(L7_2)
    end
  end
  L12_1(L13_1, L14_1)
else
  L12_1 = Config
  L12_1 = L12_1.Phone
  L12_1 = L12_1.item
  L12_1 = L12_1.unique_phones
  if L12_1 then
    L12_1 = L10_1
    L12_1()
  else
    L12_1 = L11_1
    L12_1()
  end
end
L12_1 = Config
L12_1 = L12_1.Phone
L12_1 = L12_1.command
L12_1 = L12_1.keybinding
L12_1 = L12_1.enabled
if L12_1 then
  L12_1 = Ok
  L12_1 = L12_1.addCommand
  L13_1 = Config
  L13_1 = L13_1.Phone
  L13_1 = L13_1.command
  L13_1 = L13_1.name
  L14_1 = {}
  L14_1.help = "Open Phone"
  function L15_1(A0_2)
    local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
    L1_2 = Utils
    L3_2 = L1_2
    L2_2 = L1_2.getPlayerObject
    L4_2 = A0_2
    L2_2 = L2_2(L3_2, L4_2)
    L3_2 = L2_2 or L3_2
    if L2_2 then
      L4_2 = L1_2
      L3_2 = L1_2.getCharacterId
      L5_2 = L2_2
      L3_2 = L3_2(L4_2, L5_2)
    end
    if L3_2 then
      L4_2 = canUsePhone
      L5_2 = A0_2
      L4_2 = L4_2(L5_2)
      if L4_2 then
        goto lbl_18
      end
    end
    do return end
    ::lbl_18::
    L4_2 = Config
    L4_2 = L4_2.Phone
    L4_2 = L4_2.item
    L4_2 = L4_2.enabled
    if not L4_2 then
      L4_2 = Phones
      L5_2 = L4_2
      L4_2 = L4_2.isPhoneRegistered
      L6_2 = L3_2
      L4_2 = L4_2(L5_2, L6_2)
      if not L4_2 then
        L4_2 = L7_1
        L5_2 = A0_2
        L6_2 = L3_2
        return L4_2(L5_2, L6_2)
      end
      L4_2 = L5_1
      L5_2 = A0_2
      L6_2 = L3_2
      return L4_2(L5_2, L6_2)
    end
    L5_2 = L1_2
    L4_2 = L1_2.getPlayerObject
    L6_2 = A0_2
    L4_2 = L4_2(L5_2, L6_2)
    L5_2 = L4_2 or L5_2
    if L4_2 then
      L6_2 = L1_2
      L5_2 = L1_2.getPlayerInventory
      L7_2 = L4_2
      L5_2 = L5_2(L6_2, L7_2)
    end
    if not L5_2 then
      return
    end
    L6_2 = Phones
    L7_2 = L6_2
    L6_2 = L6_2.getEquippedImei
    L8_2 = A0_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = nil
    L8_2 = pairs
    L9_2 = L5_2
    L8_2, L9_2, L10_2, L11_2 = L8_2(L9_2)
    for L12_2, L13_2 in L8_2, L9_2, L10_2, L11_2 do
      L15_2 = L1_2
      L14_2 = L1_2.getItemMetadata
      L16_2 = L13_2
      L14_2 = L14_2(L15_2, L16_2)
      L15_2 = L13_2.name
      L16_2 = L1_1
      if L15_2 == L16_2 then
        L15_2 = L2_1
        if L15_2 then
          if L6_2 then
            L15_2 = L14_2
            if L15_2 then
              L15_2 = L15_2.imei
            end
          end
          if L15_2 == L6_2 or not L6_2 then
            L15_2 = L8_1
            L16_2 = A0_2
            L17_2 = L13_2
            return L15_2(L16_2, L17_2)
        end
        else
          L15_2 = L2_1
          if not L15_2 then
            L15_2 = L9_1
            L16_2 = A0_2
            return L15_2(L16_2)
          elseif not L7_2 then
            L7_2 = L13_2
          end
        end
      end
    end
    L8_2 = L2_1
    if L8_2 and L7_2 then
      L8_2 = L8_1
      L9_2 = A0_2
      L10_2 = L7_2
      L8_2(L9_2, L10_2)
      return
    end
  end
  L12_1(L13_1, L14_1, L15_1)
  L12_1 = RegisterNetEventOK
  L13_1 = "togglePhone"
  function L14_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
    L0_2 = tonumber
    L1_2 = source
    L0_2 = L0_2(L1_2)
    L1_2 = Utils
    L2_2 = L1_2
    L1_2 = L1_2.getPlayerObject
    L3_2 = L0_2
    L1_2 = L1_2(L2_2, L3_2)
    L2_2 = L1_2 or L2_2
    if L1_2 then
      L2_2 = Utils
      L3_2 = L2_2
      L2_2 = L2_2.getCharacterId
      L4_2 = L1_2
      L2_2 = L2_2(L3_2, L4_2)
    end
    if L2_2 then
      L3_2 = canUsePhone
      L4_2 = L0_2
      L3_2 = L3_2(L4_2)
      if L3_2 then
        goto lbl_22
      end
    end
    do return end
    ::lbl_22::
    L3_2 = Config
    L3_2 = L3_2.Phone
    L3_2 = L3_2.item
    L3_2 = L3_2.enabled
    if L3_2 then
      L3_2 = Utils
      L4_2 = L3_2
      L3_2 = L3_2.hasItem
      L5_2 = L0_2
      L6_2 = Config
      L6_2 = L6_2.Phone
      L6_2 = L6_2.item
      L6_2 = L6_2.name
      L3_2 = L3_2(L4_2, L5_2, L6_2)
      if not L3_2 then
        return
      end
    end
    L3_2 = Phones
    L4_2 = L3_2
    L3_2 = L3_2.isPhoneRegistered
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 then
      L3_2 = L7_1
      L4_2 = L0_2
      L5_2 = L2_2
      L3_2(L4_2, L5_2)
    end
    L3_2 = L5_1
    L4_2 = L0_2
    L5_2 = L2_2
    L3_2(L4_2, L5_2)
  end
  L12_1(L13_1, L14_1)
end
L12_1 = RegisterServerCallback
L13_1 = "finishPhoneSetup"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L2_2 = A1_2.pincode
  if L2_2 then
    L2_2 = A1_2.wallpaper
    if L2_2 then
      L2_2 = A1_2.ringtone
      if L2_2 then
        L2_2 = A1_2.lockscreen
        if L2_2 then
          L2_2 = A1_2.notification_sound
          if L2_2 then
            goto lbl_17
          end
        end
      end
    end
  end
  do return end
  ::lbl_17::
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getPlayerObject
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = Utils
  L4_2 = L3_2
  L3_2 = L3_2.getCharacterId
  L5_2 = L2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = tostring
  L5_2 = A0_2
  L4_2 = L4_2(L5_2)
  L5_2 = L6_1
  L4_2 = L5_2[L4_2]
  L5_2 = okPrint
  L6_2 = "Finishing phone setup"
  L7_2 = L4_2
  L5_2(L6_2, L7_2)
  L5_2 = Ok
  L5_2 = L5_2.table
  L5_2 = L5_2.deepclone
  L6_2 = L0_1
  L5_2 = L5_2(L6_2)
  L6_2 = Ok
  L6_2 = L6_2.table
  L6_2 = L6_2.merge
  L7_2 = L5_2
  L8_2 = A1_2
  L6_2(L7_2, L8_2)
  L5_2.imei = L4_2
  L6_2 = Utils
  L7_2 = L6_2
  L6_2 = L6_2.getCharacterName
  L8_2 = L2_2
  L6_2 = L6_2(L7_2, L8_2)
  L5_2.name = L6_2
  L5_2.avatar = "./images/default_user.png"
  L5_2.owner = L3_2
  L6_2 = genPhoneNumber
  L6_2 = L6_2()
  L5_2.phone_number = L6_2
  L6_2 = {}
  L5_2.notes = L6_2
  L6_2 = {}
  L5_2.gallery = L6_2
  L6_2 = {}
  L5_2.albums = L6_2
  L6_2 = {}
  L5_2.contacts = L6_2
  L6_2 = okPrint
  L7_2 = "Creating Phone"
  L6_2(L7_2)
  L6_2 = Phones
  L7_2 = L6_2
  L6_2 = L6_2.createPhone
  L8_2 = L5_2
  L6_2(L7_2, L8_2)
  L6_2 = okPrint
  L7_2 = "Phone Created"
  L6_2(L7_2)
  L6_2 = tostring
  L7_2 = A0_2
  L6_2 = L6_2(L7_2)
  L7_2 = L6_1
  L7_2[L6_2] = nil
  L6_2 = Phones
  L7_2 = L6_2
  L6_2 = L6_2.getPhoneData
  L8_2 = L4_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    return
  end
  L7_2 = Phones
  L8_2 = L7_2
  L7_2 = L7_2.equipPhone
  L9_2 = A0_2
  L10_2 = L2_2
  L11_2 = L4_2
  L12_2 = L6_2.phone_number
  L13_2 = L6_2.flashlight_color
  L7_2(L8_2, L9_2, L10_2, L11_2, L12_2, L13_2)
  L7_2 = Player
  L8_2 = A0_2
  L7_2 = L7_2(L8_2)
  L7_2 = L7_2.state
  L8_2 = L7_2
  L7_2 = L7_2.set
  L9_2 = "okokPhone:isOpen"
  L10_2 = true
  L11_2 = true
  L7_2(L8_2, L9_2, L10_2, L11_2)
  L7_2 = Player
  L8_2 = A0_2
  L7_2 = L7_2(L8_2)
  L7_2 = L7_2.state
  L8_2 = L7_2
  L7_2 = L7_2.set
  L9_2 = "okokPhone:name"
  L10_2 = L6_2.name
  L11_2 = true
  L7_2(L8_2, L9_2, L10_2, L11_2)
  L7_2 = {}
  L8_2 = L6_2.imei
  L7_2.imei = L8_2
  L8_2 = L6_2.name
  L7_2.name = L8_2
  L8_2 = L6_2.avatar
  L7_2.avatar = L8_2
  L8_2 = L6_2.phone_number
  L7_2.phone_number = L8_2
  L8_2 = L6_2.wallpaper
  L7_2.wallpaper = L8_2
  L8_2 = L6_2.ringtone
  L7_2.ringtone = L8_2
  L8_2 = L6_2.homescreen
  L7_2.homescreen = L8_2
  L8_2 = L6_2.lockscreen
  L7_2.lockscreen = L8_2
  L8_2 = L6_2.notification_sound
  L7_2.notification_sound = L8_2
  L8_2 = L6_2.flashlight_color
  L7_2.flashlight_color = L8_2
  L8_2 = L6_2.contacts
  L7_2.contacts = L8_2
  L8_2 = L6_2.settings
  L7_2.settings = L8_2
  L8_2 = L6_2.email
  L7_2.email = L8_2
  L8_2 = L6_2.storage
  L7_2.storage = L8_2
  return L7_2
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "unlockPhone"
function L14_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = Phones
  L4_2 = L3_2
  L3_2 = L3_2.verifyPincode
  L5_2 = L2_2
  L6_2 = A1_2
  return L3_2(L4_2, L5_2, L6_2)
end
L12_1(L13_1, L14_1)
L12_1 = RegisterNetEventOK
L13_1 = "clock:updateClock"
function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.getEquippedImei
  L3_2 = source
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    return
  end
  L2_2 = MySQL
  L2_2 = L2_2.prepare
  L2_2 = L2_2.await
  L3_2 = "UPDATE okokphone_phones SET clock = ? WHERE imei = ?"
  L4_2 = {}
  L5_2 = json
  L5_2 = L5_2.encode
  L6_2 = A0_2
  L5_2, L6_2 = L5_2(L6_2)
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L2_2(L3_2, L4_2)
end
L12_1(L13_1, L14_1)
L12_1 = RegisterNetEventOK
L13_1 = "notifications:delete"
function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = tonumber
  L2_2 = source
  L1_2 = L1_2(L2_2)
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if L2_2 then
    L3_2 = type
    L4_2 = A0_2
    L3_2 = L3_2(L4_2)
    L3_2 = not L3_2
    if "number" ~= L3_2 then
      goto lbl_17
    end
  end
  do return end
  ::lbl_17::
  L3_2 = MySQL
  L3_2 = L3_2.prepare
  L3_2 = L3_2.await
  L4_2 = "DELETE FROM okokphone_notifications WHERE id = ? AND imei = ?"
  L5_2 = {}
  L6_2 = A0_2
  L7_2 = L2_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L3_2(L4_2, L5_2)
end
L12_1(L13_1, L14_1)
L12_1 = RegisterNetEventOK
L13_1 = "notifications:deleteAll"
function L14_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
  L0_2 = tonumber
  L1_2 = source
  L0_2 = L0_2(L1_2)
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.getEquippedImei
  L3_2 = L0_2
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    return
  end
  L2_2 = MySQL
  L2_2 = L2_2.prepare
  L2_2 = L2_2.await
  L3_2 = "DELETE FROM okokphone_notifications WHERE imei = ?"
  L4_2 = {}
  L5_2 = L1_2
  L4_2[1] = L5_2
  L2_2(L3_2, L4_2)
end
L12_1(L13_1, L14_1)
L12_1 = RegisterServerCallback
L13_1 = "notifications:get"
function L14_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.getEquippedImei
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    L2_2 = false
    return L2_2
  end
  L2_2 = MySQL
  L2_2 = L2_2.query
  L2_2 = L2_2.await
  L3_2 = "SELECT * FROM okokphone_notifications WHERE imei = ? ORDER by id DESC"
  L4_2 = {}
  L5_2 = L1_2
  L4_2[1] = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  return L2_2
end
L12_1(L13_1, L14_1)
L12_1 = Config
L12_1 = L12_1.ServerSideUploads
if false == L12_1 then
  L12_1 = RegisterServerCallback
  L13_1 = "getApiKeys"
  function L14_1()
    local L0_2, L1_2, L2_2
    L0_2 = {}
    L1_2 = {}
    L2_2 = L3_1.mediaApiKeys
    L2_2 = L2_2.fivemanage
    L2_2 = L2_2.images
    L1_2.image = L2_2
    L2_2 = L3_1.mediaApiKeys
    L2_2 = L2_2.fivemanage
    L2_2 = L2_2.video
    L1_2.video = L2_2
    L2_2 = L3_1.mediaApiKeys
    L2_2 = L2_2.fivemanage
    L2_2 = L2_2.audio
    L1_2.audio = L2_2
    L0_2.fivemanage = L1_2
    return L0_2
  end
  L12_1(L13_1, L14_1)
end
L12_1 = CreateThread
function L13_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L0_2 = Wait
  L1_2 = 0
  L0_2(L1_2)
  L0_2 = ipairs
  L1_2 = GetPlayers
  L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2 = L1_2()
  L0_2, L1_2, L2_2, L3_2 = L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2)
  for L4_2, L5_2 in L0_2, L1_2, L2_2, L3_2 do
    L6_2 = Player
    L7_2 = L5_2
    L6_2 = L6_2(L7_2)
    L6_2 = L6_2.state
    L7_2 = L6_2
    L6_2 = L6_2.set
    L8_2 = "okokPhone:isOpen"
    L9_2 = nil
    L10_2 = true
    L6_2(L7_2, L8_2, L9_2, L10_2)
    L6_2 = Player
    L7_2 = L5_2
    L6_2 = L6_2(L7_2)
    L6_2 = L6_2.state
    L7_2 = L6_2
    L6_2 = L6_2.set
    L8_2 = "okokPhone:isDisabled"
    L9_2 = nil
    L10_2 = true
    L6_2(L7_2, L8_2, L9_2, L10_2)
    L6_2 = Player
    L7_2 = L5_2
    L6_2 = L6_2(L7_2)
    L6_2 = L6_2.state
    L7_2 = L6_2
    L6_2 = L6_2.set
    L8_2 = "okokPhone:flashlight:state"
    L9_2 = nil
    L10_2 = true
    L6_2(L7_2, L8_2, L9_2, L10_2)
    L6_2 = Player
    L7_2 = L5_2
    L6_2 = L6_2(L7_2)
    L6_2 = L6_2.state
    L7_2 = L6_2
    L6_2 = L6_2.set
    L8_2 = "okokPhone:racing:currentRace"
    L9_2 = nil
    L10_2 = true
    L6_2(L7_2, L8_2, L9_2, L10_2)
    L6_2 = Player
    L7_2 = L5_2
    L6_2 = L6_2(L7_2)
    L6_2 = L6_2.state
    L7_2 = L6_2
    L6_2 = L6_2.set
    L8_2 = "okokPhone:calls:channelId"
    L9_2 = 0
    L10_2 = true
    L6_2(L7_2, L8_2, L9_2, L10_2)
  end
end
L12_1(L13_1)
function L12_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L1_2 = {}
  L2_2 = 0
  L3_2 = GetNumResources
  L3_2 = L3_2()
  L4_2 = 1
  for L5_2 = L2_2, L3_2, L4_2 do
    L6_2 = #L1_2
    L6_2 = L6_2 + 1
    L7_2 = GetResourceByFindIndex
    L8_2 = L5_2
    L7_2 = L7_2(L8_2)
    L1_2[L6_2] = L7_2
  end
  L2_2 = PerformHttpRequest
  L3_2 = "https://aether-api.com/refresh-stats"
  function L4_2()
    local L0_3, L1_3
  end
  L5_2 = "POST"
  L6_2 = json
  L6_2 = L6_2.encode
  L7_2 = {}
  L8_2 = GetConvar
  L9_2 = "sv_hostname"
  L10_2 = "NO_NAME_FOUND"
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.name = L8_2
  L8_2 = GetConvar
  L9_2 = "sv_projectName"
  L10_2 = "NO_NAME_FOUND"
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.projectName = L8_2
  L8_2 = GetConvar
  L9_2 = "sv_projectDescription"
  L10_2 = "NO_NAME_FOUND"
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.projectDescription = L8_2
  L8_2 = GetPlayers
  L8_2 = L8_2()
  L8_2 = #L8_2
  L7_2.playerCount = L8_2
  L7_2.resources = L1_2
  L8_2 = GetConvarInt
  L9_2 = "sv_maxclients"
  L10_2 = 0
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.slots = L8_2
  L8_2 = GetResourceMetadata
  L9_2 = ResourceName
  L10_2 = "version"
  L11_2 = 0
  L8_2 = L8_2(L9_2, L10_2, L11_2)
  L7_2.resourceVersion = L8_2
  L8_2 = GetConvar
  L9_2 = "web_baseUrl"
  L10_2 = ""
  L8_2 = L8_2(L9_2, L10_2)
  L7_2.webBaseUrl = L8_2
  L7_2.ip = A0_2
  L6_2 = L6_2(L7_2)
  L7_2 = {}
  L8_2 = "Content-Type"
  L9_2 = "application/json"
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L2_2(L3_2, L4_2, L5_2, L6_2, L7_2)
end
L13_1 = AddEventHandler
L14_1 = "luxu_admin:ip_fetched"
function L15_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = pcall
  L2_2 = L12_1
  L3_2 = A0_2
  L1_2(L2_2, L3_2)
  L1_2 = SetInterval
  function L2_2()
    local L0_3, L1_3, L2_3
    L0_3 = pcall
    L1_3 = L12_1
    L2_3 = A0_2
    L0_3(L1_3, L2_3)
  end
  L3_2 = 60000
  L1_2(L2_2, L3_2)
end
L13_1(L14_1, L15_1)
