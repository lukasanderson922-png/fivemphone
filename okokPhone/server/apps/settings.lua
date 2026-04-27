local L0_1, L1_1, L2_1
L0_1 = RegisterServerCallback
L1_1 = "getFlashLightColor"
function L2_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.getEquippedImei
  L3_2 = A0_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getPhoneData
  L4_2 = L1_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2
  if L3_2 then
    L3_2 = L3_2.flashlight_color
  end
  return L3_2
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerCallback
L1_1 = "updateRingtone"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = MySQL
  L3_2 = L3_2.update
  L4_2 = "UPDATE okokphone_phones SET ringtone = ? WHERE imei = ?"
  L5_2 = {}
  L6_2 = A1_2
  L7_2 = L2_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L3_2(L4_2, L5_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerCallback
L1_1 = "updateNotificationSound"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = MySQL
  L3_2 = L3_2.update
  L4_2 = "UPDATE okokphone_phones SET notification_sound = ? WHERE imei = ?"
  L5_2 = {}
  L6_2 = A1_2
  L7_2 = L2_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L3_2(L4_2, L5_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerCallback
L1_1 = "updateWallpaper"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = MySQL
  L3_2 = L3_2.update
  L4_2 = "UPDATE okokphone_phones SET wallpaper = ? WHERE imei = ?"
  L5_2 = {}
  L6_2 = A1_2
  L7_2 = L2_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L3_2(L4_2, L5_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerCallback
L1_1 = "updateLockscreen"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = MySQL
  L3_2 = L3_2.update
  L4_2 = "UPDATE okokphone_phones SET lockscreen = ? WHERE imei = ?"
  L5_2 = {}
  L6_2 = A1_2
  L7_2 = L2_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L3_2(L4_2, L5_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerCallback
L1_1 = "updateHomescreen"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2
  L2_2 = Phones
  L3_2 = L2_2
  L2_2 = L2_2.getEquippedImei
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = MySQL
  L3_2 = L3_2.update
  L4_2 = "UPDATE okokphone_phones SET homescreen = ? WHERE imei = ?"
  L5_2 = {}
  L6_2 = json
  L6_2 = L6_2.encode
  L7_2 = A1_2
  L6_2 = L6_2(L7_2)
  L7_2 = L2_2
  L5_2[1] = L6_2
  L5_2[2] = L7_2
  L3_2(L4_2, L5_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerCallback
L1_1 = "updatePincode"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L2_2 = A1_2.currentPincode
  L3_2 = A1_2.newCode
  L4_2 = Phones
  L5_2 = L4_2
  L4_2 = L4_2.getEquippedImei
  L6_2 = A0_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L5_2 = MySQL
  L5_2 = L5_2.update
  L5_2 = L5_2.await
  L6_2 = "UPDATE okokphone_phones SET pincode = ? WHERE imei = ? AND pincode = ?"
  L7_2 = {}
  L8_2 = L3_2
  L9_2 = L4_2
  L10_2 = L2_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L7_2[3] = L10_2
  L5_2 = L5_2(L6_2, L7_2)
  L6_2 = L5_2 > 0
  return L6_2
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEventOK
L1_1 = "settings:updateAvatar"
function L2_1(A0_2)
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
  L3_2 = "UPDATE okokphone_phones SET avatar = ? WHERE imei = ?"
  L4_2 = {}
  L5_2 = A0_2
  L6_2 = L1_2
  L4_2[1] = L5_2
  L4_2[2] = L6_2
  L2_2(L3_2, L4_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEventOK
L1_1 = "settings:backupPhone"
function L2_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2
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
  L3_2 = "SELECT * FROM okokphone_phones WHERE imei = ? LIMIT 1"
  L4_2 = {}
  L5_2 = L1_2
  L4_2[1] = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    return
  end
  L3_2 = {}
  L4_2 = L2_2.owner
  L5_2 = L2_2.avatar
  L6_2 = L2_2.name
  L7_2 = L2_2.phone_number
  L8_2 = L2_2.wallpaper
  L9_2 = L2_2.ringtone
  L10_2 = L2_2.notification_sound
  L11_2 = L2_2.lockscreen
  L12_2 = L2_2.homescreen
  L13_2 = L2_2.gallery
  L14_2 = L2_2.albums
  L15_2 = L2_2.notes
  L16_2 = L2_2.clock
  L17_2 = L2_2.settings
  L18_2 = L2_2.flashlight_color
  L19_2 = L2_2.email
  L20_2 = L2_2.contacts
  L21_2 = L2_2.storage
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
  L3_2[11] = L14_2
  L3_2[12] = L15_2
  L3_2[13] = L16_2
  L3_2[14] = L17_2
  L3_2[15] = L18_2
  L3_2[16] = L19_2
  L3_2[17] = L20_2
  L3_2[18] = L21_2
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "INSERT INTO okokphone_backups (owner, avatar, name, phone_number, wallpaper, ringtone, notification_sound, lockscreen, homescreen, gallery, albums, notes, clock, settings, flashlight_color, email, contacts, storage) VALUES (?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?,?) ON DUPLICATE KEY UPDATE avatar = VALUES(avatar), name = VALUES(name), phone_number = VALUES(phone_number), wallpaper = VALUES(wallpaper), ringtone = VALUES(ringtone), notification_sound = VALUES(notification_sound), lockscreen = VALUES(lockscreen), homescreen = VALUES(homescreen), gallery = VALUES(gallery), albums = VALUES(albums), contacts = VALUES(contacts), notes = VALUES(notes), clock = VALUES(clock), settings = VALUES(settings), flashlight_color = VALUES(flashlight_color), email = VALUES(email), storage = VALUES(storage)"
  L6_2 = L3_2
  L4_2(L5_2, L6_2)
  L4_2 = notifyDI
  L5_2 = L0_2
  L6_2 = {}
  L6_2.app = "settings"
  L7_2 = Locales
  L7_2 = L7_2.success
  L6_2.title = L7_2
  L7_2 = Locales
  L7_2 = L7_2.backup_success
  L6_2.text = L7_2
  L6_2.duration = 5000
  L4_2(L5_2, L6_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEventOK
L1_1 = "settings:restorePhone"
function L2_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2
  L0_2 = tonumber
  L1_2 = source
  L0_2 = L0_2(L1_2)
  L1_2 = Phones
  L2_2 = L1_2
  L1_2 = L1_2.getEquippedImei
  L3_2 = L0_2
  L1_2 = L1_2(L2_2, L3_2)
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getPlayerObject
  L4_2 = L0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = Utils
    L4_2 = L3_2
    L3_2 = L3_2.getCharacterId
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  if not L1_2 or not L3_2 then
    return
  end
  L4_2 = MySQL
  L4_2 = L4_2.prepare
  L4_2 = L4_2.await
  L5_2 = "SELECT owner FROM okokphone_backups WHERE owner = ? LIMIT 1"
  L6_2 = {}
  L7_2 = L3_2
  L6_2[1] = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L5_2 = notifyDI
    L6_2 = L0_2
    L7_2 = {}
    L7_2.app = "settings"
    L7_2.title = "Error"
    L7_2.text = "No backup found!"
    L7_2.duration = 5000
    L5_2(L6_2, L7_2)
    return
  end
  L5_2 = MySQL
  L5_2 = L5_2.prepare
  L5_2 = L5_2.await
  L6_2 = "UPDATE okokphone_phones p JOIN okokphone_backups b ON p.imei = ? SET p.avatar = b.avatar, p.name = b.name, p.phone_number = b.phone_number, p.wallpaper = b.wallpaper, p.ringtone = b.ringtone, p.notification_sound = b.notification_sound, p.lockscreen = b.lockscreen, p.homescreen = b.homescreen, p.gallery = b.gallery, p.albums = b.albums, p.notes = b.notes, p.clock = b.clock, p.settings = b.settings, p.flashlight_color = b.flashlight_color, p.email = b.email, p.contacts = b.contacts WHERE b.owner = ? AND p.imei = ?"
  L7_2 = {}
  L8_2 = L1_2
  L9_2 = L3_2
  L10_2 = L1_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L7_2[3] = L10_2
  L5_2(L6_2, L7_2)
  L5_2 = Phones
  L6_2 = L5_2
  L5_2 = L5_2.resetPlayer
  L7_2 = L0_2
  L5_2(L6_2, L7_2)
end
L0_1(L1_1, L2_1)
L0_1 = RegisterNetEventOK
L1_1 = "settings:saveSettings"
function L2_1(A0_2)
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
  L3_2 = "UPDATE okokphone_phones SET settings = ? WHERE imei = ?"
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
L0_1(L1_1, L2_1)
L0_1 = MySQL
L0_1 = L0_1.ready
function L1_1()
  local L0_2, L1_2, L2_2
  L0_2 = xpcall
  function L1_2()
    local L0_3, L1_3
    L0_3 = MySQL
    L0_3 = L0_3.query
    L1_3 = "ALTER TABLE okokphone_backups DROP COLUMN IF EXISTS notifications"
    L0_3(L1_3)
  end
  L2_2 = noop
  L0_2(L1_2, L2_2)
  L0_2 = xpcall
  function L1_2()
    local L0_3, L1_3
    L0_3 = MySQL
    L0_3 = L0_3.query
    L1_3 = "ALTER TABLE okokphone_phones DROP COLUMN IF EXISTS notifications"
    L0_3(L1_3)
  end
  L2_2 = noop
  L0_2(L1_2, L2_2)
end
L0_1(L1_1)
