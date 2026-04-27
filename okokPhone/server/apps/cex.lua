local L0_1, L1_1, L2_1, L3_1, L4_1, L5_1, L6_1, L7_1, L8_1, L9_1, L10_1
L0_1 = Ok
L0_1 = L0_1.require
L1_1 = "server.open.cex_utils"
L0_1 = L0_1(L1_1)
L1_1 = Config
L1_1 = L1_1.Wallet
L1_1 = L1_1.account
if not L1_1 then
  L1_1 = "bank"
end
L2_1 = false
L3_1 = exports
L4_1 = "getCEXURL"
function L5_1()
  local L0_2, L1_2
  L0_2 = L2_1
  if L0_2 then
    return
  end
  L0_2 = true
  L2_1 = L0_2
  L0_2 = "https://api.luxu.cc/"
  return L0_2
end
L3_1(L4_1, L5_1)
L3_1 = RegisterNetEventOK
L4_1 = "checkCex"
function L5_1()
  local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2
  L0_2 = Utils
  L1_2 = L0_2
  L0_2 = L0_2.getPlayerObject
  L2_2 = source
  L0_2 = L0_2(L1_2, L2_2)
  L1_2 = L0_2 or L1_2
  if L0_2 then
    L1_2 = Utils
    L2_2 = L1_2
    L1_2 = L1_2.getCharacterId
    L3_2 = L0_2
    L1_2 = L1_2(L2_2, L3_2)
  end
  if not L1_2 then
    return
  end
  L2_2 = MySQL
  L2_2 = L2_2.scalar
  L2_2 = L2_2.await
  L3_2 = "SELECT id FROM luxucex_accounts WHERE char_id = ? LIMIT 1"
  L4_2 = {}
  L5_2 = L1_2
  L4_2[1] = L5_2
  L2_2 = L2_2(L3_2, L4_2)
  if not L2_2 then
    L3_2 = L0_1.createAccount
    L4_2 = L1_2
    L3_2(L4_2)
  end
end
L3_1(L4_1, L5_1)
L3_1 = RegisterServerCallback
L4_1 = "cex:getBalances"
function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2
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
  if not L2_2 then
    return
  end
  L3_2 = L0_1.getAccount
  L4_2 = L2_2
  L3_2 = L3_2(L4_2)
  if not L3_2 then
    return
  end
  L4_2 = {}
  L5_2 = L3_2.balance
  L4_2.balance = L5_2
  L5_2 = L3_2.address
  L4_2.address = L5_2
  L5_2 = L3_2.crypto
  L4_2.wallet = L5_2
  return L4_2
end
L3_1(L4_1, L5_1)
L3_1 = RegisterServerCallback
L4_1 = "cex:changeAddress"
function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2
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
  if not L3_2 then
    return
  end
  L4_2 = string
  L4_2 = L4_2.match
  L5_2 = A1_2
  L6_2 = "^0x"
  L4_2 = L4_2(L5_2, L6_2)
  if not L4_2 then
    L4_2 = "0x"
    L5_2 = A1_2
    L4_2 = L4_2 .. L5_2
    A1_2 = L4_2
  end
  L4_2 = L0_1.updateAddress
  L5_2 = L3_2
  L6_2 = A1_2
  L4_2(L5_2, L6_2)
  return A1_2
end
L3_1(L4_1, L5_1)
L3_1 = RegisterServerCallback
L4_1 = "cex:withdraw"
function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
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
  if not L3_2 or not L2_2 then
    return
  end
  L4_2 = L0_1.getBalance
  L5_2 = L3_2
  L4_2 = L4_2(L5_2)
  if not L4_2 then
    return
  end
  if A1_2 > L4_2 then
    return
  end
  L5_2 = L4_2 - A1_2
  L6_2 = Utils
  L7_2 = L6_2
  L6_2 = L6_2.getAccountMoney
  L8_2 = L1_1
  L9_2 = L2_2
  L6_2 = L6_2(L7_2, L8_2, L9_2)
  L7_2 = L6_2 + A1_2
  L8_2 = Utils
  L9_2 = L8_2
  L8_2 = L8_2.setAccountMoney
  L10_2 = L1_1
  L11_2 = L7_2
  L12_2 = L2_2
  L8_2(L9_2, L10_2, L11_2, L12_2)
  L8_2 = L0_1.updateBalance
  L9_2 = L3_2
  L10_2 = L5_2
  L8_2(L9_2, L10_2)
  return L5_2
end
L3_1(L4_1, L5_1)
L3_1 = RegisterServerCallback
L4_1 = "cex:deposit"
function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2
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
  if not L3_2 or not L2_2 then
    return
  end
  L4_2 = Utils
  L5_2 = L4_2
  L4_2 = L4_2.getAccountMoney
  L6_2 = L1_1
  L7_2 = L2_2
  L4_2 = L4_2(L5_2, L6_2, L7_2)
  L5_2 = L0_1.getBalance
  L6_2 = L3_2
  L5_2 = L5_2(L6_2)
  if not L5_2 then
    return
  end
  if not L4_2 or A1_2 > L4_2 then
    return
  end
  L6_2 = L4_2 - A1_2
  L7_2 = Utils
  L8_2 = L7_2
  L7_2 = L7_2.setAccountMoney
  L9_2 = L1_1
  L10_2 = L6_2
  L11_2 = L2_2
  L7_2(L8_2, L9_2, L10_2, L11_2)
  L7_2 = L5_2 + A1_2
  L8_2 = MySQL
  L8_2 = L8_2.prepare
  L8_2 = L8_2.await
  L9_2 = "UPDATE luxucex_accounts SET balance = ? WHERE char_id = ?"
  L10_2 = {}
  L11_2 = L7_2
  L12_2 = L3_2
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L8_2(L9_2, L10_2)
  return L7_2
end
L3_1(L4_1, L5_1)
L3_1 = RegisterServerCallback
L4_1 = "cex:transfer"
function L5_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2, L19_2, L20_2, L21_2, L22_2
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
  if not L3_2 then
    return
  end
  L4_2 = A1_2.coin
  L5_2 = A1_2.amount
  L6_2 = A1_2.address
  L7_2 = MySQL
  L7_2 = L7_2.prepare
  L7_2 = L7_2.await
  L8_2 = "SELECT crypto, char_id FROM luxucex_accounts WHERE address = ? AND NOT char_id = ? LIMIT 1"
  L9_2 = {}
  L10_2 = L6_2
  L11_2 = L3_2
  L9_2[1] = L10_2
  L9_2[2] = L11_2
  L7_2 = L7_2(L8_2, L9_2)
  L8_2 = MySQL
  L8_2 = L8_2.prepare
  L8_2 = L8_2.await
  L9_2 = "SELECT address, crypto FROM luxucex_accounts WHERE char_id = ? LIMIT 1"
  L10_2 = {}
  L11_2 = L3_2
  L10_2[1] = L11_2
  L8_2 = L8_2(L9_2, L10_2)
  if not L7_2 or not L8_2 then
    return
  end
  L9_2 = L8_2.address
  L10_2 = json
  L10_2 = L10_2.decode
  L11_2 = L8_2.crypto
  L10_2 = L10_2(L11_2)
  L11_2 = json
  L11_2 = L11_2.decode
  L12_2 = L7_2.crypto
  L11_2 = L11_2(L12_2)
  L12_2 = L7_2.char_id
  L13_2 = L10_2[L4_2]
  if L13_2 then
    L13_2 = L10_2[L4_2]
    if not (L5_2 > L13_2) then
      goto lbl_58
    end
  end
  do return end
  ::lbl_58::
  L13_2 = L10_2[L4_2]
  L13_2 = L13_2 - L5_2
  L10_2[L4_2] = L13_2
  L13_2 = L11_2[L4_2]
  if not L13_2 then
    L13_2 = 0
  end
  L13_2 = L13_2 + L5_2
  L11_2[L4_2] = L13_2
  L13_2 = MySQL
  L13_2 = L13_2.transaction
  L13_2 = L13_2.await
  L14_2 = {}
  L15_2 = {}
  L15_2.query = "UPDATE luxucex_accounts SET crypto = ? WHERE char_id = ?"
  L16_2 = {}
  L17_2 = json
  L17_2 = L17_2.encode
  L18_2 = L10_2
  L17_2 = L17_2(L18_2)
  L18_2 = L3_2
  L16_2[1] = L17_2
  L16_2[2] = L18_2
  L15_2.values = L16_2
  L16_2 = {}
  L16_2.query = "UPDATE luxucex_accounts SET crypto = ? WHERE address = ?"
  L17_2 = {}
  L18_2 = json
  L18_2 = L18_2.encode
  L19_2 = L11_2
  L18_2 = L18_2(L19_2)
  L19_2 = L6_2
  L17_2[1] = L18_2
  L17_2[2] = L19_2
  L16_2.values = L17_2
  L17_2 = {}
  L17_2.query = "INSERT INTO luxucex_transfers (sender, receiver, amount, coin) VALUES (?, ?, ?, ?)"
  L18_2 = {}
  L19_2 = L9_2
  L20_2 = L6_2
  L21_2 = L5_2
  L22_2 = L4_2
  L18_2[1] = L19_2
  L18_2[2] = L20_2
  L18_2[3] = L21_2
  L18_2[4] = L22_2
  L17_2.values = L18_2
  L14_2[1] = L15_2
  L14_2[2] = L16_2
  L14_2[3] = L17_2
  L13_2 = L13_2(L14_2)
  L14_2 = CreateThread
  function L15_2()
    local L0_3, L1_3, L2_3, L3_3, L4_3, L5_3, L6_3, L7_3, L8_3, L9_3, L10_3, L11_3, L12_3, L13_3
    L0_3 = L12_2
    if L0_3 then
      L0_3 = pairs
      L1_3 = Phones
      L1_3 = L1_3.equipped
      L0_3, L1_3, L2_3, L3_3 = L0_3(L1_3)
      for L4_3, L5_3 in L0_3, L1_3, L2_3, L3_3 do
        L6_3 = L5_3.charId
        L7_3 = L12_2
        if L6_3 == L7_3 then
          L6_3 = Phones
          L7_3 = L6_3
          L6_3 = L6_3.pushNotifyViaImei
          L8_3 = L5_3.imei
          L9_3 = {}
          L9_3.app = "cex"
          L10_3 = Locales
          L10_3 = L10_3.received_transfer
          L9_3.title = L10_3
          L10_3 = Locales
          L10_3 = L10_3.received_cex_transfer
          L11_3 = L10_3
          L10_3 = L10_3.format
          L12_3 = L5_2
          L13_3 = L4_2
          L10_3 = L10_3(L11_3, L12_3, L13_3)
          L9_3.message = L10_3
          L6_3(L7_3, L8_3, L9_3)
          break
        end
      end
    end
  end
  L14_2(L15_2)
  return L13_2
end
L3_1(L4_1, L5_1)
L3_1 = RegisterServerCallback
L4_1 = "cex:getTransactions"
function L5_1(A0_2)
  local L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2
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
  if not L2_2 then
    return
  end
  L3_2 = MySQL
  L3_2 = L3_2.prepare
  L3_2 = L3_2.await
  L4_2 = "SELECT address FROM luxucex_accounts WHERE char_id = ? LIMIT 1"
  L5_2 = {}
  L6_2 = L2_2
  L5_2[1] = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  if not L3_2 then
    return
  end
  L4_2 = MySQL
  L4_2 = L4_2.query
  L4_2 = L4_2.await
  L5_2 = "SELECT * FROM luxucex_market_transactions WHERE identifier = ? ORDER BY created_at DESC"
  L6_2 = {}
  L7_2 = L2_2
  L6_2[1] = L7_2
  L4_2 = L4_2(L5_2, L6_2)
  L5_2 = MySQL
  L5_2 = L5_2.query
  L5_2 = L5_2.await
  L6_2 = "SELECT * FROM luxucex_transfers WHERE sender = ? or receiver = ? ORDER BY created_at DESC"
  L7_2 = {}
  L8_2 = L3_2
  L9_2 = L3_2
  L7_2[1] = L8_2
  L7_2[2] = L9_2
  L5_2 = L5_2(L6_2, L7_2)
  if not L5_2 or not L4_2 then
    return
  end
  L6_2 = {}
  L6_2.marketTransactions = L4_2
  L6_2.transfers = L5_2
  return L6_2
end
L3_1(L4_1, L5_1)
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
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
  if not L3_2 or not L2_2 then
    L4_2 = {}
    L4_2.success = false
    return L4_2
  end
  L4_2 = A1_2.customPrice
  if not L4_2 then
    L4_2 = exports
    L5_2 = ResourceName
    L4_2 = L4_2[L5_2]
    L5_2 = L4_2
    L4_2 = L4_2.getCoinPrice
    L6_2 = A1_2.symbol
    L4_2 = L4_2(L5_2, L6_2)
  end
  if 0 == L4_2 then
    L5_2 = {}
    L5_2.success = false
    return L5_2
  end
  L5_2 = A1_2.amount
  L5_2 = L5_2 * L4_2
  L6_2 = MySQL
  L6_2 = L6_2.prepare
  L6_2 = L6_2.await
  L7_2 = "SELECT balance, crypto FROM luxucex_accounts WHERE char_id = ?"
  L8_2 = {}
  L9_2 = L3_2
  L8_2[1] = L9_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L7_2 = {}
    L7_2.success = false
    return L7_2
  end
  L7_2 = L6_2.balance
  L7_2 = L7_2 - L5_2
  L8_2 = json
  L8_2 = L8_2.decode
  L9_2 = L6_2.crypto
  L8_2 = L8_2(L9_2)
  if not L8_2 or L7_2 < 0 then
    L9_2 = {}
    L9_2.success = false
    return L9_2
  end
  L9_2 = A1_2.symbol
  L10_2 = A1_2.symbol
  L10_2 = L8_2[L10_2]
  if not L10_2 then
    L10_2 = 0
  end
  L11_2 = A1_2.amount
  L10_2 = L10_2 + L11_2
  L8_2[L9_2] = L10_2
  L9_2 = MySQL
  L9_2 = L9_2.transaction
  L9_2 = L9_2.await
  L10_2 = {}
  L11_2 = {}
  L11_2.query = "UPDATE luxucex_accounts SET crypto = ?, balance = ? WHERE char_id = ?"
  L12_2 = {}
  L13_2 = json
  L13_2 = L13_2.encode
  L14_2 = L8_2
  L13_2 = L13_2(L14_2)
  L14_2 = L7_2
  L15_2 = L3_2
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L12_2[3] = L15_2
  L11_2.values = L12_2
  L12_2 = {}
  L12_2.query = "INSERT INTO luxucex_market_transactions (identifier, type, coin, amount, price) VALUES (?, ?, ?, ?, ?)"
  L13_2 = {}
  L14_2 = L3_2
  L15_2 = "buy"
  L16_2 = A1_2.symbol
  L17_2 = A1_2.amount
  L18_2 = L4_2
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L13_2[3] = L16_2
  L13_2[4] = L17_2
  L13_2[5] = L18_2
  L12_2.values = L13_2
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2 = L9_2(L10_2)
  L10_2 = {}
  L10_2.success = L9_2
  L10_2.balance = L7_2
  return L10_2
end
function L4_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2, L15_2, L16_2, L17_2, L18_2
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
  if not L3_2 then
    L4_2 = {}
    L4_2.success = false
    return L4_2
  end
  L4_2 = A1_2.customPrice
  if not L4_2 then
    L4_2 = exports
    L5_2 = ResourceName
    L4_2 = L4_2[L5_2]
    L5_2 = L4_2
    L4_2 = L4_2.getCoinPrice
    L6_2 = A1_2.symbol
    L4_2 = L4_2(L5_2, L6_2)
  end
  if 0 == L4_2 then
    L5_2 = {}
    L5_2.success = false
    return L5_2
  end
  L5_2 = A1_2.amount
  L5_2 = L5_2 * L4_2
  L6_2 = MySQL
  L6_2 = L6_2.prepare
  L6_2 = L6_2.await
  L7_2 = "SELECT balance, crypto FROM luxucex_accounts WHERE char_id = ?"
  L8_2 = {}
  L9_2 = L3_2
  L8_2[1] = L9_2
  L6_2 = L6_2(L7_2, L8_2)
  if not L6_2 then
    L7_2 = {}
    L7_2.success = false
    return L7_2
  end
  L7_2 = json
  L7_2 = L7_2.decode
  L8_2 = L6_2.crypto
  L7_2 = L7_2(L8_2)
  L8_2 = A1_2.symbol
  L8_2 = L7_2[L8_2]
  if L8_2 then
    L8_2 = A1_2.symbol
    L8_2 = L7_2[L8_2]
    L9_2 = A1_2.amount
    if not (L8_2 < L9_2) then
      goto lbl_67
    end
  end
  L8_2 = {}
  L8_2.success = false
  do return L8_2 end
  ::lbl_67::
  L8_2 = A1_2.symbol
  L9_2 = A1_2.symbol
  L9_2 = L7_2[L9_2]
  L10_2 = A1_2.amount
  L9_2 = L9_2 - L10_2
  L7_2[L8_2] = L9_2
  L8_2 = A1_2.symbol
  L8_2 = L7_2[L8_2]
  if L8_2 < 0 then
    L8_2 = A1_2.symbol
    L7_2[L8_2] = 0
  end
  L8_2 = L6_2.balance
  L8_2 = L8_2 + L5_2
  L9_2 = MySQL
  L9_2 = L9_2.transaction
  L9_2 = L9_2.await
  L10_2 = {}
  L11_2 = {}
  L11_2.query = "UPDATE luxucex_accounts SET crypto = ?, balance = ? WHERE char_id = ?"
  L12_2 = {}
  L13_2 = json
  L13_2 = L13_2.encode
  L14_2 = L7_2
  L13_2 = L13_2(L14_2)
  L14_2 = L8_2
  L15_2 = L3_2
  L12_2[1] = L13_2
  L12_2[2] = L14_2
  L12_2[3] = L15_2
  L11_2.values = L12_2
  L12_2 = {}
  L12_2.query = "INSERT INTO luxucex_market_transactions  (identifier, type, coin, amount, price) VALUES(?, ?, ?, ?, ?)"
  L13_2 = {}
  L14_2 = L3_2
  L15_2 = "sell"
  L16_2 = A1_2.symbol
  L17_2 = A1_2.amount
  L18_2 = L4_2
  L13_2[1] = L14_2
  L13_2[2] = L15_2
  L13_2[3] = L16_2
  L13_2[4] = L17_2
  L13_2[5] = L18_2
  L12_2.values = L13_2
  L10_2[1] = L11_2
  L10_2[2] = L12_2
  L9_2 = L9_2(L10_2)
  L10_2 = {}
  L10_2.success = L9_2
  L10_2.balance = L8_2
  return L10_2
end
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
  if not L2_2 then
    return
  end
  L3_2 = MySQL
  L3_2 = L3_2.prepare
  L3_2 = L3_2.await
  L4_2 = "SELECT crypto FROM luxucex_accounts WHERE char_id = ? LIMIT 1"
  L5_2 = {}
  L6_2 = L2_2
  L5_2[1] = L6_2
  L3_2 = L3_2(L4_2, L5_2)
  if L3_2 then
    L4_2 = json
    L4_2 = L4_2.decode
    L5_2 = L3_2
    L4_2 = L4_2(L5_2)
    if L4_2 then
      goto lbl_32
    end
  end
  L4_2 = false
  ::lbl_32::
  return L4_2
end
function L6_1(A0_2)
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
  if not L2_2 then
    return
  end
  L3_2 = MySQL
  L3_2 = L3_2.prepare
  L3_2 = L3_2.await
  L4_2 = "SELECT balance FROM luxucex_accounts WHERE char_id = ? LIMIT 1"
  L5_2 = {}
  L6_2 = L2_2
  L5_2[1] = L6_2
  return L3_2(L4_2, L5_2)
end
L7_1 = exports
L8_1 = "marketBuy"
L9_1 = L3_1
L7_1(L8_1, L9_1)
L7_1 = exports
L8_1 = "marketSell"
L9_1 = L4_1
L7_1(L8_1, L9_1)
L7_1 = exports
L8_1 = "getCexHoldings"
L9_1 = L5_1
L7_1(L8_1, L9_1)
L7_1 = exports
L8_1 = "getCexBalance"
L9_1 = L6_1
L7_1(L8_1, L9_1)
L7_1 = exports
L8_1 = "getCexUtils"
function L9_1()
  local L0_2, L1_2
  L0_2 = Ok
  L0_2 = L0_2.table
  L0_2 = L0_2.deepclone
  L1_2 = L0_1
  return L0_2(L1_2)
end
L7_1(L8_1, L9_1)
L7_1 = Config
L7_1 = L7_1.Cex
L7_1 = L7_1.enable_convert_command
if true == L7_1 then
  L7_1 = RegisterCommand
  L8_1 = "ConvertCexAssets"
  function L9_1()
    local L0_2, L1_2, L2_2, L3_2, L4_2, L5_2, L6_2, L7_2, L8_2, L9_2, L10_2, L11_2, L12_2, L13_2, L14_2
    L0_2 = {}
    L1_2 = Utils
    L1_2 = L1_2.framework
    if "qb" ~= L1_2 then
      L1_2 = Utils
      L1_2 = L1_2.framework
      if "esx" ~= L1_2 then
        goto lbl_44
      end
    end
    L1_2 = MySQL
    L1_2 = L1_2.query
    L1_2 = L1_2.await
    L2_2 = "SELECT citizenid, license, luxucexassets, luxucwbalance, luxucryptoaddress FROM players"
    L1_2 = L1_2(L2_2)
    if not L1_2 then
      return
    end
    L2_2 = ipairs
    L3_2 = L1_2
    L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
    for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
      L8_2 = #L0_2
      L8_2 = L8_2 + 1
      L9_2 = {}
      L10_2 = L7_2.citizenid
      L9_2.char_id = L10_2
      L10_2 = math
      L10_2 = L10_2.floor
      L11_2 = L7_2.luxucwbalance
      L10_2 = L10_2(L11_2)
      L9_2.balance = L10_2
      L10_2 = L7_2.luxucexassets
      L9_2.crypto = L10_2
      L10_2 = L7_2.luxucryptoaddress
      L9_2.address = L10_2
      L0_2[L8_2] = L9_2
    end
    goto lbl_80
    ::lbl_44::
    L1_2 = Utils
    L1_2 = L1_2.framework
    if "esx" == L1_2 then
      L1_2 = MySQL
      L1_2 = L1_2.query
      L1_2 = L1_2.await
      L2_2 = "SELECT identifier, luxucexassets, luxucwbalance, luxucryptoaddress FROM users"
      L1_2 = L1_2(L2_2)
      if not L1_2 then
        return
      end
      L2_2 = ipairs
      L3_2 = L1_2
      L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
      for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
        L8_2 = #L0_2
        L8_2 = L8_2 + 1
        L9_2 = {}
        L10_2 = L7_2.identifier
        L9_2.char_id = L10_2
        L10_2 = math
        L10_2 = L10_2.floor
        L11_2 = L7_2.luxucwbalance
        L10_2 = L10_2(L11_2)
        L9_2.balance = L10_2
        L10_2 = L7_2.luxucexassets
        L9_2.crypto = L10_2
        L10_2 = L7_2.luxucryptoaddress
        L9_2.address = L10_2
        L0_2[L8_2] = L9_2
      end
    end
    ::lbl_80::
    L1_2 = {}
    L2_2 = ipairs
    L3_2 = L0_2
    L2_2, L3_2, L4_2, L5_2 = L2_2(L3_2)
    for L6_2, L7_2 in L2_2, L3_2, L4_2, L5_2 do
      L8_2 = #L1_2
      L8_2 = L8_2 + 1
      L9_2 = {}
      L9_2.query = "INSERT IGNORE INTO luxucex_accounts (char_id, balance, crypto, address) VALUES (?, ?, ?, ?)"
      L10_2 = {}
      L11_2 = L7_2.char_id
      L12_2 = L7_2.balance
      L13_2 = L7_2.crypto
      L14_2 = L7_2.address
      L10_2[1] = L11_2
      L10_2[2] = L12_2
      L10_2[3] = L13_2
      L10_2[4] = L14_2
      L9_2.values = L10_2
      L1_2[L8_2] = L9_2
    end
    L2_2 = MySQL
    L2_2 = L2_2.transaction
    L2_2 = L2_2.await
    L3_2 = L1_2
    L2_2 = L2_2(L3_2)
    if L2_2 then
      L3_2 = print
      L4_2 = "Converted "
      L5_2 = #L0_2
      L6_2 = " users"
      L4_2 = L4_2 .. L5_2 .. L6_2
      L3_2(L4_2)
    else
      L3_2 = Ok
      L3_2 = L3_2.print
      L3_2 = L3_2.error
      L4_2 = "Failed to convert Cex users to new table"
      L3_2(L4_2)
    end
  end
  L10_1 = true
  L7_1(L8_1, L9_1, L10_1)
end
