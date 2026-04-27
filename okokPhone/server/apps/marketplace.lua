local L0_1, L1_1, L2_1
L0_1 = RegisterServerCallback
L1_1 = "marketplace:getAds"
function L2_1()
  local L0_2, L1_2
  L0_2 = MySQL
  L0_2 = L0_2.query
  L0_2 = L0_2.await
  L1_2 = "SELECT id,title,description,price,img,phone_number, expiration,created_at FROM okp_marketplace_ads ORDER BY created_at DESC"
  L0_2 = L0_2(L1_2)
  return L0_2
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerCallback
L1_1 = "marketplace:getMyAds"
function L2_1(A0_2)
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
  L3_2 = MySQL
  L3_2 = L3_2.query
  L3_2 = L3_2.await
  L4_2 = "SELECT id,title,description,price,img,phone_number, expiration,created_at FROM okp_marketplace_ads WHERE creator = ? ORDER BY created_at DESC"
  L5_2 = {}
  L6_2 = L2_2
  L5_2[1] = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  return L3_2
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerCallback
L1_1 = "marketplace:deleteAd"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getPlayerObject
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = Utils
    L4_2 = L3_2
    L3_2 = L3_2.getCharacterId
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  L4_2 = MySQL
  L4_2 = L4_2.update
  L5_2 = "DELETE FROM `okp_marketplace_ads` WHERE id = ? AND creator = ?"
  L6_2 = {}
  L7_2 = A1_2
  L8_2 = L3_2
  L6_2[1] = L7_2
  L6_2[2] = L8_2
  L4_2(L5_2, L6_2)
  L4_2 = true
  return L4_2
end
L0_1(L1_1, L2_1)
L0_1 = RegisterServerCallback
L1_1 = "marketplace:createAd"
function L2_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2
  L2_2 = Utils
  L3_2 = L2_2
  L2_2 = L2_2.getPlayerObject
  L4_2 = A0_2
  L2_2 = L2_2(L3_2, L4_2)
  L3_2 = L2_2 or L3_2
  if L2_2 then
    L3_2 = Utils
    L4_2 = L3_2
    L3_2 = L3_2.getCharacterId
    L5_2 = L2_2
    L3_2 = L3_2(L4_2, L5_2)
  end
  L4_2 = Phones
  L5_2 = L4_2
  L4_2 = L4_2.getPhoneNumber
  L6_2 = A0_2
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    return
  end
  L5_2 = genUUID
  L5_2 = L5_2()
  L6_2 = MySQL
  L6_2 = L6_2.insert
  L6_2 = L6_2.await
  L7_2 = "INSERT INTO `okp_marketplace_ads` (id,title,description,price,img,creator,phone_number, expiration, created_at) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)"
  L8_2 = {}
  L9_2 = L5_2
  L10_2 = A1_2.title
  L11_2 = A1_2.description
  L12_2 = A1_2.price
  L13_2 = A1_2.img
  L14_2 = L3_2
  L15_2 = L4_2
  L16_2 = A1_2.expiration
  L17_2 = A1_2.created_at
  L8_2[1] = L9_2
  L8_2[2] = L10_2
  L8_2[3] = L11_2
  L8_2[4] = L12_2
  L8_2[5] = L13_2
  L8_2[6] = L14_2
  L8_2[7] = L15_2
  L8_2[8] = L16_2
  L8_2[9] = L17_2
  L6_2(L7_2, L8_2)
  L6_2 = MySQL
  L6_2 = L6_2.query
  L6_2 = L6_2.await
  L7_2 = "SELECT id,title,description,price,img,phone_number,expiration,created_at FROM okp_marketplace_ads WHERE id = ? LIMIT 1"
  L8_2 = {}
  L9_2 = L5_2
  L8_2[1] = L9_2
  L6_2 = L6_2(L7_2, L8_2)
  L7_2 = CreateThread
  function L8_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3
    L0_3 = pairs
    L1_3 = Phones
    L1_3 = L1_3.equipped
    L0_3, L1_3, L2_3, L3_3 = L0_3(L1_3)
    for L4_3, L5_3 in L0_3, L1_3, L2_3, L3_3 do
      L6_3 = L5_3.src
      L7_3 = A0_2
      if L6_3 ~= L7_3 then
        L6_3 = Phones
        L7_3 = L6_3
        L6_3 = L6_3.pushNotifyViaImei
        L8_3 = L5_3.imei
        L9_3 = {}
        L9_3.app = "marketplace"
        L10_3 = Locales
        L10_3 = L10_3.new_listing
        L9_3.title = L10_3
        L10_3 = A1_2.title
        L9_3.message = L10_3
        L6_3(L7_3, L8_3, L9_3)
      end
    end
  end
  L7_2(L8_2)
  L7_2 = L6_2[1]
  if L7_2 then
    L7_2 = A1_2.description
    L8_2 = discord
    L8_2 = L8_2.settings
    L8_2 = L8_2.marketplace
    L8_2 = L8_2.show_discord_id
    if L8_2 then
      L8_2 = GetPlayerIdentifierByType
      L9_2 = tostring
      L10_2 = A0_2
      L9_2 = L9_2(L10_2)
      L10_2 = "discord"
      L8_2 = L8_2(L9_2, L10_2)
      if not L8_2 then
        L8_2 = "DISCORD_ID_NOT_PRESENT"
      end
      L9_2 = A1_2.description
      L10_2 = "\n"
      L11_2 = "%s: <@%s>"
      L12_2 = L11_2
      L11_2 = L11_2.format
      L13_2 = Locales
      L13_2 = L13_2.author
      L15_2 = L8_2
      L14_2 = L8_2.gsub
      L16_2 = "discord:"
      L17_2 = ""
      L14_2, L15_2, L16_2, L17_2 = L14_2(L15_2, L16_2, L17_2)
      L11_2 = L11_2(L12_2, L13_2, L14_2, L15_2, L16_2, L17_2)
      L9_2 = L9_2 .. L10_2 .. L11_2
      L7_2 = L9_2
    end
    L8_2 = L4_2
    L9_2 = discord
    L9_2 = L9_2.settings
    L9_2 = L9_2.marketplace
    L9_2 = L9_2.show_license
    if L9_2 then
      L9_2 = GetPlayerIdentifierByType
      L10_2 = tostring
      L11_2 = A0_2
      L10_2 = L10_2(L11_2)
      L11_2 = "license2"
      L9_2 = L9_2(L10_2, L11_2)
      L10_2 = "%s - %s"
      L11_2 = L10_2
      L10_2 = L10_2.format
      L12_2 = L4_2
      L13_2 = L9_2
      L10_2 = L10_2(L11_2, L12_2, L13_2)
      L8_2 = L10_2
    end
    L9_2 = {}
    L9_2.color = 6591981
    L10_2 = Locales
    L10_2 = L10_2.new_listing
    L9_2.title = L10_2
    L9_2.description = L7_2
    L10_2 = {}
    L10_2.name = L8_2
    L11_2 = Logos
    L11_2 = L11_2.DefaultUser
    L10_2.icon_url = L11_2
    L9_2.author = L10_2
    L10_2 = {}
    L11_2 = {}
    L12_2 = Locales
    L12_2 = L12_2.price
    if not L12_2 then
      L12_2 = "Price"
    end
    L11_2.name = L12_2
    L12_2 = "$"
    L13_2 = tostring
    L14_2 = A1_2.price
    L13_2 = L13_2(L14_2)
    L12_2 = L12_2 .. L13_2
    L11_2.value = L12_2
    L11_2.inline = true
    L12_2 = {}
    L13_2 = Locales
    L13_2 = L13_2.phone
    if not L13_2 then
      L13_2 = "Contact"
    end
    L12_2.name = L13_2
    L12_2.value = L4_2
    L12_2.inline = true
    L10_2[1] = L11_2
    L10_2[2] = L12_2
    L9_2.fields = L10_2
    L10_2 = {}
    L11_2 = A1_2.img
    L10_2.url = L11_2
    L9_2.thumbnail = L10_2
    L10_2 = discord
    L10_2 = L10_2.genTimestamp
    L10_2 = L10_2()
    L9_2.timestamp = L10_2
    L10_2 = discord
    L11_2 = L10_2
    L10_2 = L10_2.sendAppHook
    L12_2 = {}
    L12_2.app = "marketplace"
    L12_2.username = "Marketplace"
    L13_2 = Logos
    L13_2 = L13_2.Marketplace
    L12_2.avatar_url = L13_2
    L12_2.data = L9_2
    L10_2(L11_2, L12_2)
  end
  L7_2 = L6_2[1]
  return L7_2
end
L0_1(L1_1, L2_1)
L0_1 = SetInterval
function L1_1()
  local L0_2, L1_2
  L0_2 = MySQL
  L0_2 = L0_2.update
  L1_2 = "DELETE FROM okp_marketplace_ads WHERE expiration < NOW()"
  L0_2(L1_2)
end
L2_1 = 3600000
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
    L0_3 = L0_3.await
    L1_3 = "ALTER TABLE okp_marketplace_ads MODIFY COLUMN phone_number VARCHAR(255)"
    L0_3(L1_3)
  end
  L2_2 = noop
  L0_2(L1_2, L2_2)
end
L0_1(L1_1)
