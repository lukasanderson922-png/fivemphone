local L0_1, L1_1, L2_1, L3_1
L0_1 = Ok
L0_1 = L0_1.require
L1_1 = "config.apps.wallet"
L0_1 = L0_1(L1_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "getWallet"
L1_1(L2_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "sendBankMoney"
L1_1(L2_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "wallet:getInvoices"
L1_1(L2_1)
L1_1 = RegisterNUIServerCallback
L2_1 = "wallet:payInvoice"
L1_1(L2_1)
L1_1 = RegisterNuiCallback
L2_1 = "wallet:getOkokBillingState"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2, L4_2
  L2_2 = GetResourceState
  L3_2 = "okokBilling"
  L2_2 = L2_2(L3_2)
  L2_2 = "started" == L2_2
  L3_2 = A1_2
  L4_2 = L2_2
  L3_2(L4_2)
end
L1_1(L2_1, L3_1)
L1_1 = RegisterNuiCallback
L2_1 = "wallet:getConfig"
function L3_1(A0_2, A1_2)
  local L2_2, L3_2
  L2_2 = A1_2
  L3_2 = L0_1
  L2_2(L3_2)
end
L1_1(L2_1, L3_1)
