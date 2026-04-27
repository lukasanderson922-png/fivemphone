local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1
L0_1 = {}
L1_1 = {}
L0_1.equipped = L1_1
Phones = L0_1
L0_1 = setmetatable
L1_1 = {}
L2_1 = {}
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
  L2_2 = GetResourceKvpString
  L3_2 = "disabledNotifications:%s"
  L4_2 = L3_2
  L3_2 = L3_2.format
  L5_2 = A1_2
  L3_2, L4_2, L5_2, L6_2 = L3_2(L4_2, L5_2)
  L2_2 = L2_2(L3_2, L4_2, L5_2, L6_2)
  if not L2_2 then
    L3_2 = rawset
    L4_2 = A0_2
    L5_2 = A1_2
    L6_2 = {}
    L3_2(L4_2, L5_2, L6_2)
    L3_2 = {}
    return L3_2
  end
  L3_2 = json
  L3_2 = L3_2.decode
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L2_2 = L3_2
  L3_2 = rawset
  L4_2 = A0_2
  L5_2 = A1_2
  L6_2 = L2_2
  L3_2(L4_2, L5_2, L6_2)
  return L2_2
end
L2_1.__index = L3_1
L0_1 = L0_1(L1_1, L2_1)
L1_1 = RegisterServerCallback
L2_1 = "notifications:getDisabled"
function L3_1(A0_2)
  local L1_2, L2_2, L3_2
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.getEquippedImei
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  if not L1_2 then
    return
  end
  L2_2 = L0_1
  L2_2 = L2_2[L1_2]
  return L2_2
end
L1_1(L2_1, L3_1)
L1_1 = RegisterNetEventOK
L2_1 = "notifications:toggleDisabled"
function L3_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = tonumber
  L2_2 = source
  L1_2 = L1_2(L2_2)
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = SetResourceKvp
  L4_2 = "disabledNotifications:%s"
  L5_2 = L4_2
  L4_2 = L4_2.format
  L6_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = json
  L5_2 = L5_2.encode
  L6_2 = A0_2
  L7_2 = {}
  L7_2.empty_table_as_array = false
  L5_2, L6_2, L7_2 = L5_2(L6_2, L7_2)
  L3_2(L4_2, L5_2, L6_2, L7_2)
  L3_2 = L0_1
  L3_2[L2_2] = A0_2
end
L1_1(L2_1, L3_1)
L1_1 = Phones
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2, L23_2, L24_2, L25_2, L26_2
  L2_2 = okPrint
  L3_2 = "Creating phone for "
  L4_2 = A1_2.owner
  L5_2 = " with imei "
  L6_2 = A1_2.imei
  L3_2 = L3_2 .. L4_2 .. L5_2 .. L6_2
  L2_2(L3_2)
  L2_2 = genTimestamp
  L2_2 = L2_2()
  L3_2 = MySQL
  L3_2 = L3_2.prepare
  L3_2 = L3_2.await
  L4_2 = "INSERT INTO okokphone_phones (imei, name, avatar, owner, phone_number, pincode, wallpaper, ringtone, notification_sound, lockscreen, homescreen, gallery, albums, contacts, notes, flashlight_color,clock, settings, storage, created_at) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?)"
  L5_2 = {}
  L6_2 = A1_2.imei
  L7_2 = A1_2.name
  L8_2 = A1_2.avatar
  L9_2 = A1_2.owner
  L10_2 = A1_2.phone_number
  L11_2 = A1_2.pincode
  L12_2 = A1_2.wallpaper
  L13_2 = A1_2.ringtone
  L14_2 = A1_2.notification_sound
  L15_2 = A1_2.lockscreen
  L16_2 = json
  L16_2 = L16_2.encode
  L17_2 = A1_2.homescreen
  L16_2 = L16_2(L17_2)
  L17_2 = json
  L17_2 = L17_2.encode
  L18_2 = A1_2.gallery
  L17_2 = L17_2(L18_2)
  L18_2 = json
  L18_2 = L18_2.encode
  L19_2 = A1_2.albums
  L18_2 = L18_2(L19_2)
  L19_2 = json
  L19_2 = L19_2.encode
  L20_2 = A1_2.contacts
  L19_2 = L19_2(L20_2)
  L20_2 = json
  L20_2 = L20_2.encode
  L21_2 = A1_2.notes
  L20_2 = L20_2(L21_2)
  L21_2 = json
  L21_2 = L21_2.encode
  L22_2 = A1_2.flashlight_color
  L21_2 = L21_2(L22_2)
  L22_2 = json
  L22_2 = L22_2.encode
  L23_2 = A1_2.clock
  L22_2 = L22_2(L23_2)
  L23_2 = json
  L23_2 = L23_2.encode
  L24_2 = A1_2.settings
  L23_2 = L23_2(L24_2)
  L24_2 = json
  L24_2 = L24_2.encode
  L25_2 = {}
  L26_2 = {}
  L25_2.apps = L26_2
  L24_2 = L24_2(L25_2)
  L25_2 = L2_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L5_2[3] = L8_2
  L5_2[4] = L9_2
  L5_2[5] = L10_2
  L5_2[6] = L11_2
  L5_2[7] = L12_2
  L5_2[8] = L13_2
  L5_2[9] = L14_2
  L5_2[10] = L15_2
  L5_2[11] = L16_2
  L5_2[12] = L17_2
  L5_2[13] = L18_2
  L5_2[14] = L19_2
  L5_2[15] = L20_2
  L5_2[16] = L21_2
  L5_2[17] = L22_2
  L5_2[18] = L23_2
  L5_2[19] = L24_2
  L5_2[20] = L25_2
  L3_2(L4_2, L5_2)
end
L1_1.createPhone = L2_1
L1_1 = Phones
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = MySQL
  L2_2 = L2_2.update
  L2_2 = L2_2.await
  L3_2 = "DELETE FROM okokphone_phones WHERE imei = ?"
  L4_2 = {}
  L5_2 = A1_2
  L4_2[1] = L5_2
  L2_2(L3_2, L4_2)
end
L1_1.wipePhone = L2_1
L1_1 = Phones
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.equipped
  L3_2 = tostring
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2[L3_2] = nil
  L2_2 = triggerClientEvent
  L3_2 = "resetPhone"
  L4_2 = A1_2
  L2_2(L3_2, L4_2)
end
L1_1.resetPlayer = L2_1
L1_1 = Phones
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L3_2 = A0_2
  L2_2 = A0_2.getEquippedImei
  L4_2 = A1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L4_2 = A0_2
  L3_2 = A0_2.getPhoneData
  L5_2 = L2_2
  return L3_2(L4_2, L5_2)
end
L1_1.getPhoneDataFromSource = L2_1
L1_1 = Phones
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = MySQL
  L2_2 = L2_2.prepare
  L2_2 = L2_2.await
  L3_2 = "SELECT imei FROM okokphone_phones WHERE imei = ? LIMIT 1"
  L4_2 = {}
  L5_2 = A1_2
  L4_2[1] = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = nil ~= L2_2
  return L3_2
end
L1_1.isPhoneRegistered = L2_1
L1_1 = Phones
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = MySQL
  L2_2 = L2_2.prepare
  L2_2 = L2_2.await
  L3_2 = "SELECT imei FROM okokphone_phones WHERE phone_number = ? LIMIT 1"
  L4_2 = {}
  L5_2 = A1_2
  L4_2[1] = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  return L2_2
end
L1_1.getImeiFromPhoneNumber = L2_1
L1_1 = Phones
function L2_1(A0_2, A1_2)
  local L2_2
  L2_2 = L0_1
  L2_2 = L2_2[A0_2]
  L2_2 = L2_2[A1_2]
  L2_2 = true ~= L2_2
  return L2_2
end
L1_1.canReceivePushNotification = L2_1
L1_1 = Phones
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = MySQL
  L2_2 = L2_2.single
  L2_2 = L2_2.await
  L3_2 = "SELECT * FROM okokphone_phones WHERE imei = ? LIMIT 1"
  L4_2 = {}
  L5_2 = A1_2
  L4_2[1] = L5_2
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
  L4_2 = L2_2.owner
  L3_2.owner = L4_2
  L4_2 = L2_2.phone_number
  L3_2.phone_number = L4_2
  L4_2 = L2_2.pincode
  L3_2.pincode = L4_2
  L4_2 = L2_2.wallpaper
  L3_2.wallpaper = L4_2
  L4_2 = L2_2.ringtone
  L3_2.ringtone = L4_2
  L4_2 = L2_2.lockscreen
  L3_2.lockscreen = L4_2
  L4_2 = L2_2.notification_sound
  L3_2.notification_sound = L4_2
  L4_2 = json
  L4_2 = L4_2.decode
  L5_2 = L2_2.flashlight_color
  L4_2 = L4_2(L5_2)
  L3_2.flashlight_color = L4_2
  L4_2 = json
  L4_2 = L4_2.decode
  L5_2 = L2_2.homescreen
  L4_2 = L4_2(L5_2)
  L3_2.homescreen = L4_2
  L4_2 = json
  L4_2 = L4_2.decode
  L5_2 = L2_2.gallery
  L4_2 = L4_2(L5_2)
  L3_2.gallery = L4_2
  L4_2 = json
  L4_2 = L4_2.decode
  L5_2 = L2_2.albums
  L4_2 = L4_2(L5_2)
  L3_2.albums = L4_2
  L4_2 = json
  L4_2 = L4_2.decode
  L5_2 = L2_2.contacts
  L4_2 = L4_2(L5_2)
  L3_2.contacts = L4_2
  L4_2 = json
  L4_2 = L4_2.decode
  L5_2 = L2_2.notes
  L4_2 = L4_2(L5_2)
  L3_2.notes = L4_2
  L4_2 = L2_2.clock
  if L4_2 then
    L4_2 = json
    L4_2 = L4_2.decode
    L5_2 = L2_2.clock
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_79
    end
  end
  L4_2 = {}
  L5_2 = {}
  L4_2.alarms = L5_2
  ::lbl_79::
  L3_2.clock = L4_2
  L4_2 = json
  L4_2 = L4_2.decode
  L5_2 = L2_2.settings
  L4_2 = L4_2(L5_2)
  L3_2.settings = L4_2
  L4_2 = L2_2.email
  L3_2.email = L4_2
  L4_2 = json
  L4_2 = L4_2.decode
  L5_2 = L2_2.storage
  L4_2 = L4_2(L5_2)
  L3_2.storage = L4_2
  return L3_2
end
L1_1.getPhoneData = L2_1
L1_1 = {}
L1_1.flashlight_color = true
L1_1.homescreen = true
L1_1.gallery = true
L1_1.albums = true
L1_1.contacts = true
L1_1.notes = true
L1_1.settings = true
L1_1.clock = true
L2_1 = Phones
function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = "SELECT `%s` FROM `okokphone_phones` WHERE imei = ? LIMIT 1"
  L4_2 = L3_2
  L3_2 = L3_2.format
  L5_2 = A2_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = L3_2
  L6_2 = {}
  L7_2 = A1_2
  L6_2[1] = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = false
    return L5_2
  end
  L5_2 = L1_1
  L5_2 = L5_2[A2_2]
  if L5_2 then
    L5_2 = json
    L5_2 = L5_2.decode
    L6_2 = L4_2
    L5_2 = L5_2(L6_2)
    if L5_2 then
      goto lbl_29
    end
  end
  L5_2 = L4_2
  ::lbl_29::
  return L5_2
end
L2_1.getPhoneDataByKey = L3_1
L2_1 = Phones
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = MySQL
  L2_2 = L2_2.prepare
  L2_2 = L2_2.await
  L3_2 = "SELECT owner FROM okokphone_phones WHERE imei = ? LIMIT 1"
  L4_2 = {}
  L5_2 = A1_2
  L4_2[1] = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  return L2_2
end
L2_1.getOwner = L3_1
L2_1 = Phones
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = MySQL
  L2_2 = L2_2.prepare
  L2_2 = L2_2.await
  L3_2 = "SELECT email FROM okokphone_phones WHERE imei = ? LIMIT 1"
  L4_2 = {}
  L5_2 = A1_2
  L4_2[1] = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  return L2_2
end
L2_1.getEmail = L3_1
L2_1 = Phones
function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L3_2 = "%s@%s"
  L4_2 = L3_2
  L3_2 = L3_2.format
  L5_2 = A2_2
  L6_2 = Config
  L6_2 = L6_2.Email
  L6_2 = L6_2.email_domain
  L3_2 = L3_2(L4_2, L5_2, L6_2)
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "UPDATE okokphone_phones SET email = ? WHERE imei = ?"
  L6_2 = {}
  L7_2 = L3_2
  L8_2 = A1_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2(L5_2, L6_2)
end
L2_1.createEmail = L3_1
L2_1 = Phones
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = MySQL
  L2_2 = L2_2.single
  L2_2 = L2_2.await
  L3_2 = "SELECT * FROM okokphone_backups WHERE account = ? LIMIT 1"
  L4_2 = {}
  L5_2 = A1_2
  L4_2[1] = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  return L2_2
end
L2_1.getBackup = L3_1
L2_1 = Phones
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.equipped
  L3_2 = tostring
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L2_2 = A0_2.equipped
    L3_2 = tostring
    L4_2 = A1_2
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2[L3_2]
    L2_2 = L2_2.imei
    if L2_2 then
      goto lbl_17
    end
  end
  L2_2 = nil
  ::lbl_17::
  return L2_2
end
L2_1.getEquippedImei = L3_1
L2_1 = Phones
function L3_1(A0_2, A1_2, A2_2, A3_2, A4_2, A5_2)
  local L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L6_2 = A5_2 or nil
  if not A5_2 then
    L6_2 = {}
    L6_2.r = 255
    L6_2.g = 255
    L6_2.b = 255
  end
  L7_2 = Player
  L8_2 = A1_2
  L7_2 = L7_2(L8_2)
  L7_2 = L7_2.state
  L8_2 = L7_2
  L7_2 = L7_2.set
  L9_2 = "okokPhone:flashlight:color"
  L10_2 = L6_2
  L11_2 = true
  L7_2(L8_2, L9_2, L10_2, L11_2)
  L7_2 = Utils
  L8_2 = L7_2
  L7_2 = L7_2.getCharacterId
  L9_2 = A2_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = A0_2.equipped
  L9_2 = tostring
  L10_2 = A1_2
  L9_2 = L9_2(L10_2)
  L10_2 = {}
  L10_2.src = A1_2
  L10_2.imei = A3_2
  L10_2.phoneNumber = A4_2
  L11_2 = GetPlayerPed
  L12_2 = A1_2
  L11_2 = L11_2(L12_2)
  L10_2.ped = L11_2
  L10_2.charId = L7_2
  L8_2[L9_2] = L10_2
  L8_2 = Utils
  L9_2 = L8_2
  L8_2 = L8_2.setPhoneNumber
  L10_2 = A2_2
  L11_2 = A4_2
  L8_2(L9_2, L10_2, L11_2)
  L9_2 = A0_2
  L8_2 = A0_2.storeLastPhoneUsed
  L10_2 = L7_2
  L11_2 = A3_2
  L8_2(L9_2, L10_2, L11_2)
  L8_2 = Player
  L9_2 = A1_2
  L8_2 = L8_2(L9_2)
  L8_2 = L8_2.state
  L9_2 = L8_2
  L8_2 = L8_2.set
  L10_2 = "okokPhone:PhoneNumber"
  L11_2 = A4_2
  L12_2 = true
  L8_2(L9_2, L10_2, L11_2, L12_2)
  L8_2 = TriggerEvent
  L9_2 = "okokPhone:Server:PhoneEquipped"
  L10_2 = A1_2
  L11_2 = A3_2
  L12_2 = A4_2
  L13_2 = L7_2
  L8_2(L9_2, L10_2, L11_2, L12_2, L13_2)
end
L2_1.equipPhone = L3_1
L2_1 = Phones
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = A0_2.equipped
  L3_2 = tostring
  L4_2 = A1_2
  L3_2 = L3_2(L4_2)
  L2_2 = L2_2[L3_2]
  if L2_2 then
    L2_2 = A0_2.equipped
    L3_2 = tostring
    L4_2 = A1_2
    L3_2 = L3_2(L4_2)
    L2_2 = L2_2[L3_2]
    L2_2 = L2_2.phoneNumber
    if L2_2 then
      goto lbl_17
    end
  end
  L2_2 = nil
  ::lbl_17::
  return L2_2
end
L2_1.getPhoneNumber = L3_1
L2_1 = Phones
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = Phones
  L3_2 = L3_2.equipped
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = L7_2.phoneNumber
    if L8_2 == A1_2 then
      L8_2 = tonumber
      L9_2 = L6_2
      return L8_2(L9_2)
    end
  end
end
L2_1.findPlayerByPhoneNumber = L3_1
L2_1 = Phones
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = Phones
  L3_2 = L3_2.equipped
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = L7_2.imei
    if L8_2 == A1_2 then
      L8_2 = tonumber
      L9_2 = L6_2
      return L8_2(L9_2)
    end
  end
end
L2_1.findPlayerByEquippedImei = L3_1
L2_1 = Phones
function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2
  L4_2 = A0_2
  L3_2 = A0_2.getPhoneData
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = L3_2.pincode
  L4_2 = L4_2 == A2_2
  return L4_2
end
L2_1.verifyPincode = L3_1
L2_1 = Phones
function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2
  L3_2 = MySQL
  L3_2 = L3_2.prepare
  L3_2 = L3_2.await
  L4_2 = "UPDATE okokphone_phones SET pincode = ? WHERE imei = ?"
  L5_2 = {}
  L6_2 = A2_2
  L7_2 = A1_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L3_2(L4_2, L5_2)
end
L2_1.updatePincode = L3_1
L2_1 = Phones
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A0_2.equipped
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = L7_2.phoneNumber
    if L8_2 == A1_2 then
      L8_2 = GetPlayerName
      L9_2 = L6_2
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L8_2 = tonumber
        L9_2 = L6_2
        return L8_2(L9_2)
      end
    end
  end
end
L2_1.getSourceByPhoneNumber = L3_1
L2_1 = Phones
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L2_2 = pairs
  L3_2 = A0_2.equipped
  L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
  for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
    L8_2 = L7_2.imei
    if L8_2 == A1_2 then
      L8_2 = GetPlayerName
      L9_2 = L6_2
      L8_2 = L8_2(L9_2)
      if L8_2 then
        L8_2 = tonumber
        L9_2 = L6_2
        return L8_2(L9_2)
      end
    end
  end
end
L2_1.getSourceByImei = L3_1
L2_1 = Phones
function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2
  L3_2 = SetResourceKvp
  L4_2 = "last_phone_used:%s"
  L5_2 = L4_2
  L4_2 = L4_2.format
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = A2_2
  L3_2(L4_2, L5_2)
end
L2_1.storeLastPhoneUsed = L3_1
L2_1 = Phones
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = GetResourceKvpString
  L3_2 = "last_phone_used:%s"
  L4_2 = L3_2
  L3_2 = L3_2.format
  L5_2 = A1_2
  L3_2, L4_2, L5_2 = L3_2(L4_2, L5_2)
  return L2_2(L3_2, L4_2, L5_2)
end
L2_1.getLastPhoneUsed = L3_1
L2_1 = Phones
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = MySQL
  L2_2 = L2_2.prepare
  L2_2 = L2_2.await
  L3_2 = "SELECT storage FROM okokphone_phones WHERE imei = ? LIMIT 1"
  L4_2 = {}
  L5_2 = A0_2
  L4_2[1] = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = false
    return L3_2
  end
  L3_2 = json
  L3_2 = L3_2.decode
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  L4_2 = L3_2.apps
  L4_2 = L4_2[A1_2]
  if not L4_2 then
    L4_2 = {}
  end
  return L4_2
end
L2_1.getAppStorage = L3_1
L2_1 = Phones
function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
  L3_2 = type
  L4_2 = A2_2
  L3_2 = L3_2(L4_2)
  if "table" == L3_2 then
    L3_2 = table
    L3_2 = L3_2.type
    L4_2 = A2_2
    L3_2 = L3_2(L4_2)
    if "hash" == L3_2 then
      goto lbl_15
    end
  end
  L3_2 = error
  L4_2 = "data must be a hash table {key = value}"
  L3_2(L4_2)
  ::lbl_15::
  L3_2 = MySQL
  L3_2 = L3_2.prepare
  L3_2 = L3_2.await
  L4_2 = "SELECT storage FROM okokphone_phones WHERE imei = ? LIMIT 1"
  L5_2 = {}
  L6_2 = A0_2
  L5_2[1] = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    L4_2 = false
    return L4_2
  end
  L4_2 = json
  L4_2 = L4_2.decode
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  L5_2 = L4_2.apps
  L5_2[A1_2] = A2_2
  L5_2 = MySQL
  L5_2 = L5_2.update
  L5_2 = L5_2.await
  L6_2 = "UPDATE okokphone_phones SET storage = ? WHERE imei = ?"
  L7_2 = {}
  L8_2 = json
  L8_2 = L8_2.encode
  L9_2 = L4_2
  L8_2 = L8_2(L9_2)
  L9_2 = A0_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L5_2 = L5_2(L6_2, L7_2)
  L5_2 = 1 == L5_2
  return L5_2
end
L2_1.setAppStorage = L3_1
L2_1 = exports
L3_1 = "getAppStorage"
L4_1 = Phones
L4_1 = L4_1.getAppStorage
L2_1(L3_1, L4_1)
L2_1 = exports
L3_1 = "setAppStorage"
L4_1 = Phones
L4_1 = L4_1.setAppStorage
L2_1(L3_1, L4_1)
L2_1 = Phones
function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = nil
  L4_2 = pairs
  L5_2 = Phones
  L5_2 = L5_2.equipped
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
  for L8_2, L9_2 in L4_2, L5_2, L6_2, L7_2 do
    L10_2 = L9_2.phoneNumber
    if L10_2 == A1_2 then
      L3_2 = L9_2.imei
      break
    end
  end
  if L3_2 then
    L4_2 = A0_2.canReceivePushNotification
    L5_2 = L3_2
    L6_2 = A2_2.app
    L4_2 = L4_2(L5_2, L6_2)
    if L4_2 then
      goto lbl_24
    end
  end
  do return end
  ::lbl_24::
  L4_2 = {}
  L5_2 = genUUID
  L5_2 = L5_2()
  L4_2.id = L5_2
  L5_2 = A2_2.app
  L4_2.app = L5_2
  L5_2 = A2_2.title
  L4_2.title = L5_2
  L5_2 = A2_2.message
  L4_2.message = L5_2
  L5_2 = getTimeMs
  L5_2 = L5_2()
  L4_2.created_at = L5_2
  L5_2 = A2_2.type
  L4_2.type = L5_2
  L5_2 = A2_2.coords
  L4_2.coords = L5_2
  L5_2 = A2_2.img
  L4_2.img = L5_2
  L5_2 = MySQL
  L5_2 = L5_2.insert
  L5_2 = L5_2.await
  L6_2 = "INSERT INTO okokphone_notifications (imei, app, title, message, `type`, coords) SELECT p.imei, ?, ?, ?, ?, ? FROM okokphone_phones p WHERE p.phone_number = ?"
  L7_2 = {}
  L8_2 = A2_2.app
  L9_2 = A2_2.title
  L10_2 = A2_2.message
  L11_2 = A2_2.type
  if not L11_2 then
    L11_2 = "normal"
  end
  L12_2 = A2_2.coords
  if L12_2 then
    L12_2 = json
    L12_2 = L12_2.encode
    L13_2 = A2_2.coords
    L12_2 = L12_2(L13_2)
  end
  L13_2 = A1_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L7_2[3] = L10_2
  L7_2[4] = L11_2
  L7_2[5] = L12_2
  L7_2[6] = L13_2
  L5_2(L6_2, L7_2)
  L6_2 = A0_2
  L5_2 = A0_2.getSourceByPhoneNumber
  L7_2 = A1_2
  L5_2 = L5_2(L6_2, L7_2)
  if L5_2 then
    L6_2 = triggerClientEvent
    L7_2 = "receivePushNotification"
    L8_2 = L5_2
    L9_2 = L4_2
    L6_2(L7_2, L8_2, L9_2)
  end
end
L2_1.pushNotify = L3_1
L2_1 = exports
L3_1 = "pushNotify"
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.pushNotify
  L4_2 = A0_2
  L5_2 = A1_2
  L2_2(L3_2, L4_2, L5_2)
end
L2_1(L3_1, L4_1)
L2_1 = Phones
function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2
  if not A2_2 then
    L3_2 = {}
    A2_2 = L3_2
  end
  L3_2 = {}
  L4_2 = genUUID
  L4_2 = L4_2()
  L3_2.id = L4_2
  L4_2 = A1_2.app
  L3_2.app = L4_2
  L4_2 = A1_2.title
  L3_2.title = L4_2
  L4_2 = A1_2.message
  L3_2.message = L4_2
  L4_2 = getTimeMs
  L4_2 = L4_2()
  L3_2.created_at = L4_2
  L4_2 = A1_2.type
  L3_2.type = L4_2
  L4_2 = A1_2.coords
  L3_2.coords = L4_2
  L4_2 = A1_2.img
  L3_2.img = L4_2
  L4_2 = pairs
  L5_2 = Phones
  L5_2 = L5_2.equipped
  L4_2, L5_2, L6_2, L7_2 = L4_2(L5_2)
  for L8_2, L9_2 in L4_2, L5_2, L6_2, L7_2 do
    L10_2 = Ok
    L10_2 = L10_2.array
    L10_2 = L10_2.find
    L11_2 = A2_2
    function L12_2(A0_3)
      local L1_3
      L1_3 = L9_2.imei
      L1_3 = L1_3 == A0_3
      return L1_3
    end
    L10_2 = L10_2(L11_2, L12_2)
    if not L10_2 then
      L11_2 = A0_2.canReceivePushNotification
      L12_2 = L9_2.imei
      L13_2 = A1_2.app
      L11_2 = L11_2(L12_2, L13_2)
      if not L11_2 then
      else
        L11_2 = MySQL
        L11_2 = L11_2.insert
        L12_2 = "INSERT INTO okokphone_notifications (imei, app, title, message, `type`, coords) SELECT p.imei, ?, ?, ?, ?, ? FROM okokphone_phones p WHERE p.phone_number = ?"
        L13_2 = {}
        L14_2 = A1_2.app
        L15_2 = A1_2.title
        L16_2 = A1_2.message
        L17_2 = A1_2.type
        if not L17_2 then
          L17_2 = "normal"
        end
        L18_2 = A1_2.coords
        if L18_2 then
          L18_2 = json
          L18_2 = L18_2.encode
          L19_2 = A1_2.coords
          L18_2 = L18_2(L19_2)
        end
        L19_2 = L9_2.phoneNumber
        L13_2[1] = L14_2
        L13_2[2] = L15_2
        L13_2[3] = L16_2
        L13_2[4] = L17_2
        L13_2[5] = L18_2
        L13_2[6] = L19_2
        L11_2(L12_2, L13_2)
      end
    end
  end
  L4_2 = triggerClientEvent
  L5_2 = "receivePushNotification"
  L6_2 = -1
  L7_2 = L3_2
  L4_2(L5_2, L6_2, L7_2)
end
L2_1.pushNotifyAll = L3_1
L2_1 = Phones
function L3_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L3_2 = A0_2.canReceivePushNotification
  L4_2 = A1_2
  L5_2 = A2_2.app
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L3_2 = {}
  L4_2 = genUUID
  L4_2 = L4_2()
  L3_2.id = L4_2
  L4_2 = A2_2.app
  L3_2.app = L4_2
  L4_2 = A2_2.title
  L3_2.title = L4_2
  L4_2 = A2_2.message
  L3_2.message = L4_2
  L4_2 = getTimeMs
  L4_2 = L4_2()
  L3_2.created_at = L4_2
  L4_2 = A2_2.type
  L3_2.type = L4_2
  L4_2 = A2_2.coords
  L3_2.coords = L4_2
  L4_2 = A2_2.img
  L3_2.img = L4_2
  L4_2 = MySQL
  L4_2 = L4_2.insert
  L4_2 = L4_2.await
  L5_2 = "INSERT INTO okokphone_notifications (imei, app, title, message, `type`, coords) VALUES (?, ?, ?, ?, ?, ?)"
  L6_2 = {}
  L7_2 = A1_2
  L8_2 = A2_2.app
  L9_2 = A2_2.title
  L10_2 = A2_2.message
  L11_2 = A2_2.type
  if not L11_2 then
    L11_2 = "normal"
  end
  L12_2 = A2_2.coords
  if L12_2 then
    L12_2 = json
    L12_2 = L12_2.encode
    L13_2 = A2_2.coords
    L12_2 = L12_2(L13_2)
  end
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L6_2[3] = L9_2
  L6_2[4] = L10_2
  L6_2[5] = L11_2
  L6_2[6] = L12_2
  L4_2(L5_2, L6_2)
  L5_2 = A0_2
  L4_2 = A0_2.getSourceByImei
  L6_2 = A1_2
  L4_2 = L4_2(L5_2, L6_2)
  if L4_2 then
    L5_2 = triggerClientEvent
    L6_2 = "receivePushNotification"
    L7_2 = L4_2
    L8_2 = L3_2
    L5_2(L6_2, L7_2, L8_2)
  end
end
L2_1.pushNotifyViaImei = L3_1
L2_1 = exports
L3_1 = "pushNotifyViaPhoneNumber"
function L4_1(...)
  local L0_2, L1_2, L2_2
  L0_2 = Phones
  L1_2 = L0_2
  L0_2 = L0_2.pushNotify
  L2_2 = ...
  L0_2(L1_2, L2_2)
end
L2_1(L3_1, L4_1)
L2_1 = exports
L3_1 = "pushNotifyViaImei"
function L4_1(...)
  local L0_2, L1_2, L2_2
  L0_2 = Phones
  L1_2 = L0_2
  L0_2 = L0_2.pushNotifyViaImei
  L2_2 = ...
  L0_2(L1_2, L2_2)
end
L2_1(L3_1, L4_1)
function L2_1(A0_2, A1_2, A2_2)
  local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L3_2 = Phones
  L4_2 = L3_2
  L3_2 = L3_2.getLastPhoneUsed
  L5_2 = A1_2
  L3_2 = L3_2(L4_2, L5_2)
  L4_2 = Phones
  L5_2 = L4_2
  L4_2 = L4_2.getPhoneData
  L6_2 = L3_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L5_2 = Utils
  L6_2 = L5_2
  L5_2 = L5_2.hasPhone
  L7_2 = A2_2
  L8_2 = L3_2
  L5_2 = L5_2(L6_2, L7_2, L8_2)
  if L5_2 then
    L5_2 = Phones
    L6_2 = L5_2
    L5_2 = L5_2.equipPhone
    L7_2 = A0_2
    L8_2 = A2_2
    L9_2 = L3_2
    L10_2 = L4_2.phone_number
    L11_2 = L4_2.flashlight_color
    L5_2(L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  end
  L5_2 = triggerClientEvent
  L6_2 = "equipPhone"
  L7_2 = A0_2
  L8_2 = L4_2
  L5_2(L6_2, L7_2, L8_2)
end
L3_1 = RegisterNetEventOK
L4_1 = "os:saveStorage"
function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L1_2 = tonumber
  L2_2 = source
  L1_2 = L1_2(L2_2)
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = MySQL
  L3_2 = L3_2.update
  L3_2 = L3_2.await
  L4_2 = "UPDATE okokphone_phones SET storage = ? WHERE imei = ?"
  L5_2 = {}
  L6_2 = json
  L6_2 = L6_2.encode
  L7_2 = A0_2
  L6_2 = L6_2(L7_2)
  L7_2 = L2_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L3_2(L4_2, L5_2)
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNetEvent
L4_1 = "okokPhone:Server:setFlashLightRGB"
function L5_1(A0_2)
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
  L3_2 = "UPDATE okokphone_phones SET flashlight_color = ? WHERE imei = ?"
  L4_2 = {}
  L5_2 = json
  L5_2 = L5_2.encode
  L6_2 = A0_2
  L5_2 = L5_2(L6_2)
  L6_2 = L1_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L2_2(L3_2, L4_2)
end
L3_1(L4_1, L5_1)
L3_1 = SetInterval
function L4_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2
  L0_2 = {}
  L1_2 = pairs
  L2_2 = Phones
  L2_2 = L2_2.equipped
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = GetEntityCoords
    L8_2 = L6_2.ped
    L7_2 = L7_2(L8_2)
    L8_2 = #L0_2
    L8_2 = L8_2 + 1
    L9_2 = {}
    L9_2.query = "UPDATE okokphone_phones SET last_location = ? WHERE imei = ?"
    L10_2 = {}
    L11_2 = json
    L11_2 = L11_2.encode
    L12_2 = {}
    L13_2 = L7_2.x
    L12_2.x = L13_2
    L13_2 = L7_2.y
    L12_2.y = L13_2
    L13_2 = L7_2.z
    L12_2.z = L13_2
    L11_2 = L11_2(L12_2)
    L12_2 = L6_2.imei
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L9_2.values = L10_2
    L0_2[L8_2] = L9_2
  end
  L1_2 = L0_2[1]
  if L1_2 then
    L1_2 = MySQL
    L1_2 = L1_2.transaction
    L2_2 = L0_2
    L1_2(L2_2)
  end
end
L5_1 = 300000
L3_1(L4_1, L5_1)
L3_1 = AddEventHandler
L4_1 = "playerDropped"
function L5_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L0_2 = source
  L1_2 = pairs
  L2_2 = Phones
  L2_2 = L2_2.equipped
  L1_2, L2_2, L3_2, L4_2 = L1_2(L2_2)
  for L5_2, L6_2 in L1_2, L2_2, L3_2, L4_2 do
    L7_2 = tostring
    L8_2 = L0_2
    L7_2 = L7_2(L8_2)
    if L5_2 == L7_2 then
      L7_2 = Phones
      L7_2 = L7_2.equipped
      L7_2[L5_2] = nil
    end
  end
end
L3_1(L4_1, L5_1)
L3_1 = AddEventHandler
L4_1 = "okokPhone:Server:PlayerLoaded"
function L5_1(A0_2)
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
  if not L1_2 or not L2_2 then
    return
  end
  L3_2 = L2_1
  L4_2 = A0_2
  L5_2 = L2_2
  L6_2 = L1_2
  L3_2(L4_2, L5_2, L6_2)
end
L3_1(L4_1, L5_1)
L3_1 = MySQL
L3_1 = L3_1.ready
function L4_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2
  L0_2 = xpcall
  function L1_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3
    L0_3 = pcall
    function L1_3()
      local L0_4, L1_4
      L0_4 = MySQL
      L0_4 = L0_4.query
      L0_4 = L0_4.await
      L1_4 = "SELECT storage FROM okokphone_phones LIMIT 1"
      return L0_4(L1_4)
    end
    L0_3 = L0_3(L1_3)
    if L0_3 then
      return
    end
    L1_3 = MySQL
    L1_3 = L1_3.query
    L1_3 = L1_3.await
    L2_3 = "ALTER TABLE okokphone_phones ADD COLUMN storage LONGTEXT DEFAULT NULL"
    L1_3(L2_3)
    L1_3 = MySQL
    L1_3 = L1_3.query
    L1_3 = L1_3.await
    L2_3 = "ALTER TABLE okokphone_backups ADD COLUMN storage LONGTEXT DEFAULT NULL"
    L1_3(L2_3)
    L1_3 = json
    L1_3 = L1_3.encode
    L2_3 = {}
    L3_3 = {}
    L2_3.apps = L3_3
    L1_3 = L1_3(L2_3)
    L2_3 = MySQL
    L2_3 = L2_3.update
    L2_3 = L2_3.await
    L3_3 = "UPDATE okokphone_phones SET storage = ? WHERE storage IS NULL"
    L4_3 = {}
    L5_3 = L1_3
    L4_3[1] = L5_3
    L2_3(L3_3, L4_3)
    L2_3 = MySQL
    L2_3 = L2_3.update
    L2_3 = L2_3.await
    L3_3 = "UPDATE okokphone_backups SET storage = ? WHERE storage IS NULL"
    L4_3 = {}
    L5_3 = L1_3
    L4_3[1] = L5_3
    L2_3(L3_3, L4_3)
  end
  function L2_2(A0_3)
    local L1_3, L2_3
    L1_3 = Ok
    L1_3 = L1_3.print
    L1_3 = L1_3.error
    L2_3 = "Something went wrong during storage verification"
    L1_3(L2_3)
    L1_3 = Ok
    L1_3 = L1_3.print
    L1_3 = L1_3.error
    L2_3 = A0_3
    L1_3(L2_3)
  end
  L0_2(L1_2, L2_2)
  L0_2 = pairs
  L1_2 = Utils
  L2_2 = L1_2
  L1_2 = L1_2.getPlayersList
  L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2 = L1_2(L2_2)
  L0_2, L1_2, L2_2, L3_2 = L0_2(L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2)
  for L4_2, L5_2 in L0_2, L1_2, L2_2, L3_2 do
    L6_2 = Utils
    L7_2 = L6_2
    L6_2 = L6_2.getPlayerSource
    L8_2 = L5_2
    L6_2 = L6_2(L7_2, L8_2)
    L7_2 = Utils
    L8_2 = L7_2
    L7_2 = L7_2.getCharacterId
    L9_2 = L5_2
    L7_2 = L7_2(L8_2, L9_2)
    L8_2 = L2_1
    L9_2 = L6_2
    L10_2 = L7_2
    L11_2 = L5_2
    L8_2(L9_2, L10_2, L11_2)
  end
end
L3_1(L4_1)
L3_1 = IsDev
if L3_1 then
  L3_1 = RegisterCommand
  L4_1 = "notify"
  function L5_1(A0_2, A1_2, A2_2)
    local L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
    L3_2 = Phones
    L4_2 = L3_2
    L3_2 = L3_2.getEquippedImei
    L5_2 = A0_2
    L3_2 = L3_2(L4_2, L5_2)
    if not L3_2 then
      return
    end
    L4_2 = {}
    L5_2 = tostring
    L6_2 = math
    L6_2 = L6_2.random
    L7_2 = 1
    L8_2 = 1000000
    L6_2, L7_2, L8_2 = L6_2(L7_2, L8_2)
    L5_2 = L5_2(L6_2, L7_2, L8_2)
    L4_2.id = L5_2
    L4_2.type = "normal"
    L5_2 = GetGameTimer
    L5_2 = L5_2()
    L4_2.created_at = L5_2
    L5_2 = A1_2[1]
    if not L5_2 then
      L5_2 = "settings"
    end
    L4_2.app = L5_2
    L4_2.title = "test"
    L4_2.message = "test"
    L4_2.duration = 5000
    L5_2 = Phones
    L6_2 = L5_2
    L5_2 = L5_2.pushNotifyViaImei
    L7_2 = L3_2
    L8_2 = L4_2
    L5_2(L6_2, L7_2, L8_2)
  end
  L3_1(L4_1, L5_1)
  L3_1 = print
  L4_1 = "registered dev commands"
  L3_1(L4_1)
end
L3_1 = exports
L4_1 = "callPhoneMethod"
function L5_1(A0_2, ...)
  local L1_2, L2_2, L3_2
  L1_2 = Phones
  L1_2 = L1_2[A0_2]
  L2_2 = Phones
  L3_2 = ...
  return L1_2(L2_2, L3_2)
end
L3_1(L4_1, L5_1)
