# ECPay API Integration Guide

## Merchant Credentials

After your application is approved, ECPay issues three credentials:

| Field | Purpose | Where to store it |
|------|------|----------|
| `MerchantID` | Identifies the store | Environment variable |
| `HashKey` | Used for signing | Environment variable (never hard-code) |
| `HashIV` | Used for signing | Environment variable (never hard-code) |

Fixed values for the test environment (the official public sandbox, which you can use directly):

```
MerchantID = 2000132
HashKey    = 5294y06JbISpM5x9
HashIV     = v77hoKGq4kWxNNIS
```

Get the production credentials from the back office. **Never mix them with the test environment.**

---

## CheckMacValue Signing Algorithm

This is the part of ECPay most prone to errors. **This value must be calculated for every API request and every callback.**

### Calculation steps

```
1. Sort all parameters (excluding CheckMacValue itself) alphabetically by key
2. Join them into QueryString format: key1=val1&key2=val2&...
3. Wrap with HashKey and HashIV at the start and end:
   HashKey=<HashKey>&<QueryString>&HashIV=<HashIV>
4. URL encode (lowercase)
5. MD5 or SHA256 (depending on EncryptType)
6. Convert to uppercase
```

### Special URL encode rules

ECPay's URL encode differs from the standard one. The following characters are **not encoded**:

```
- * . ! ( )
```

Also, spaces must be encoded as `%20` (not `+`).

### Python implementation

```python
import hashlib
import urllib.parse

def generate_check_mac_value(params: dict, hash_key: str, hash_iv: str, encrypt_type: int = 1) -> str:
    """
    encrypt_type: 0 = MD5, 1 = SHA256
    """
    # Step 1: sort
    sorted_params = sorted(params.items(), key=lambda x: x[0].lower())
    
    # Step 2: build the QueryString
    query_string = "&".join(f"{k}={v}" for k, v in sorted_params)
    
    # Step 3: add HashKey / HashIV
    raw = f"HashKey={hash_key}&{query_string}&HashIV={hash_iv}"
    
    # Step 4: URL encode (lowercase)
    encoded = ecpay_url_encode(raw)
    
    # Step 5: hash
    if encrypt_type == 0:
        result = hashlib.md5(encoded.encode("utf-8")).hexdigest()
    else:
        result = hashlib.sha256(encoded.encode("utf-8")).hexdigest()
    
    # Step 6: uppercase
    return result.upper()


def ecpay_url_encode(s: str) -> str:
    """ECPay-style URL encode: lowercase, but - * . ! ( ) are not encoded"""
    # urllib.parse.quote does not encode unreserved chars by default
    # ECPay requires safe to include these characters
    encoded = urllib.parse.quote(s, safe="-_.!~*'()")
    # ECPay requires everything lowercase
    # But only the hex after % needs to be lowercase; urllib defaults to uppercase, so convert
    import re
    return re.sub(r'%[0-9A-F]{2}', lambda m: m.group(0).lower(), encoded)
```

### Verifying the callback signature

```python
def verify_callback(params: dict, hash_key: str, hash_iv: str) -> bool:
    received_mac = params.get("CheckMacValue", "")
    
    # Remove CheckMacValue itself, then recalculate
    params_without_mac = {k: v for k, v in params.items() if k != "CheckMacValue"}
    
    expected_mac = generate_check_mac_value(params_without_mac, hash_key, hash_iv)
    
    return received_mac.upper() == expected_mac.upper()
```

---

## Creating a Payment Order (AIO API)

### Endpoint

```
Test: https://payment-stage.ecpay.com.tw/Cashier/AioCheckOut/V5
Production: https://payment.ecpay.com.tw/Cashier/AioCheckOut/V5
```

This API is not a JSON POST. It is a **form POST**, and the response is an HTML page (displayed directly via redirect).

### Required parameters

| Parameter | Description | Example |
|------|------|------|
| `MerchantID` | Merchant ID | `2000132` |
| `MerchantTradeNo` | Order number (unique, alphanumeric, ≤20 characters) | `ORD20240115001` |
| `MerchantTradeDate` | Order time | `2024/01/15 10:30:00` |
| `PaymentType` | Always `aio` | `aio` |
| `TotalAmount` | Amount (integer, NT$) | `1500` |
| `TradeDesc` | Transaction description (URL encoded) | `%E8%A8%82%E5%96%AE` |
| `ItemName` | Item name; separate multiple items with `#` | `T恤#帽子` |
| `ReturnURL` | Callback webhook URL (must be publicly accessible) | `https://shop.tw/ecpay/notify` |
| `ChoosePayment` | Payment method | See table below |
| `CheckMacValue` | Signature | Calculated |

### ChoosePayment values

| Value | Payment method |
|----|---------|
| `Credit` | Credit card (including installments and lump-sum) |
| `WebATM` | Web ATM (the user transfers directly) |
| `ATM` | ATM virtual account (the system generates an account number and the user transfers on their own) |
| `CVS` | Convenience store code payment |
| `BARCODE` | Convenience store barcode payment |
| `ALL` | Show all options for the user to choose from |
| `LinePay` | LINE Pay |
| `ApplePay` | Apple Pay (Safari only) |

### Python example: creating an order

```python
import datetime
import requests

def create_ecpay_order(order_id: str, amount: int, items: list[str]) -> str:
    """Returns the ECPay payment page HTML (output it directly to the browser)"""
    
    params = {
        "MerchantID": MERCHANT_ID,
        "MerchantTradeNo": order_id,          # Unique, max 20 characters
        "MerchantTradeDate": datetime.datetime.now().strftime("%Y/%m/%d %H:%M:%S"),
        "PaymentType": "aio",
        "TotalAmount": amount,
        "TradeDesc": "線上商店訂單",
        "ItemName": "#".join(items),           # Separate multiple items with #
        "ReturnURL": "https://shop.tw/ecpay/notify",    # webhook
        "ClientBackURL": "https://shop.tw/order/done",  # Page to return to after payment
        "ChoosePayment": "ALL",
        "EncryptType": 1,                       # SHA256
    }
    
    params["CheckMacValue"] = generate_check_mac_value(params, HASH_KEY, HASH_IV)
    
    # Build an HTML form and auto-submit it
    html = '<form id="ecpay" action="{url}" method="post">'.format(
        url="https://payment-stage.ecpay.com.tw/Cashier/AioCheckOut/V5"
    )
    for key, value in params.items():
        html += f'<input type="hidden" name="{key}" value="{value}">'
    html += '</form><script>document.getElementById("ecpay").submit();</script>'
    
    return html
```

### Extra parameters for ATM virtual accounts

When using `ChoosePayment=ATM`, you must also add:

| Parameter | Description | Default |
|------|------|------|
| `ExpireDate` | Payment deadline (in days) | 3 (max 60) |

ATM payment notifications are **not instant**. After the user transfers the money, ECPay takes about **5 to 30 minutes** to confirm before it sends the callback.

### Extra parameters for CVS convenience store codes

| Parameter | Description | Default |
|------|------|------|
| `StoreExpireDate` | Payment deadline (in minutes) | 10080 (7 days, max 43200) |
| `Desc_1` to `Desc_4` | Notes on the convenience store receipt (optional) | — |

CVS amount limit: **NT$30 to NT$20,000**. Above that, use ATM instead.

---

## Webhook (ReturnURL) Handling

### Example of the POST body ECPay sends back

```
MerchantID=2000132
&MerchantTradeNo=ORD20240115001
&StoreID=
&RtnCode=1
&RtnMsg=Succeeded
&TradeNo=2401151030000001
&TradeAmt=1500
&PaymentDate=2024/01/15 10:35:22
&PaymentType=Credit_CreditCard
&PaymentTypeChargeFee=41
&TradeDate=2024/01/15 10:30:00
&SimulatePaid=0
&CustomField1=
&CheckMacValue=ABCD1234...
```

`RtnCode=1` means payment succeeded. **Any other value means failure or still pending.**

### Webhook handler (Django example)

```python
from django.http import HttpResponse
from django.views.decorators.csrf import csrf_exempt
import urllib.parse

@csrf_exempt
def ecpay_notify(request):
    if request.method != "POST":
        return HttpResponse(status=405)
    
    # The ECPay POST is form-encoded
    params = dict(request.POST)
    params = {k: v[0] for k, v in params.items()}  # Convert QueryDict to dict
    
    # Step 1: verify the signature
    if not verify_callback(params, HASH_KEY, HASH_IV):
        return HttpResponse("0|Error", content_type="text/plain")
    
    trade_no = params["MerchantTradeNo"]
    rtn_code = params["RtnCode"]
    ecpay_trade_no = params["TradeNo"]
    
    # Step 2: idempotent handling (a repeated callback must not be processed twice)
    order = Order.objects.select_for_update().get(trade_no=trade_no)
    if order.status == "paid":
        return HttpResponse("1|OK", content_type="text/plain")
    
    # Step 3: update the status
    if rtn_code == "1":
        order.status = "paid"
        order.ecpay_trade_no = ecpay_trade_no
        order.save()
        # Trigger follow-up processes (shipping notification, etc.)
        trigger_fulfillment(order)
    else:
        order.status = "payment_failed"
        order.save()
    
    # Step 4: you must respond with "1|OK", otherwise ECPay will retry
    return HttpResponse("1|OK", content_type="text/plain")
```

**Key point**: the callback must return `1|OK` (plain text). Otherwise ECPay retries up to **6 times**, at 1-hour intervals.

### The two-stage callback for ATM

ATM payments involve **two** URLs:

| Parameter | When | Purpose |
|------|------|------|
| `ReturnURL` | After the user transfers and ECPay confirms the deposit | Mark the order as paid (primary) |
| `PeriodReturnURL` | Each charge of a recurring payment | For subscriptions |

When an ATM order is created, ECPay also calls `ReturnURL` once with `RtnCode=2`, which means the **virtual account has been generated and payment is awaited** (not that payment succeeded).

```python
ATM_PENDING_CODES = {
    "2": "虛擬帳號已產生，等待繳款",  # Virtual account generated, awaiting payment
}
PAYMENT_SUCCESS_CODE = "1"
```

---

## Querying Order Status (Active Query API)

Don't rely on webhooks alone. Run a reconciliation job every day that actively queries order status.

### Endpoint

```
Test: https://payment-stage.ecpay.com.tw/Cashier/QueryTradeInfo/V5
Production: https://payment.ecpay.com.tw/Cashier/QueryTradeInfo/V5
```

### Parameters

```python
def query_trade_info(merchant_trade_no: str) -> dict:
    params = {
        "MerchantID": MERCHANT_ID,
        "MerchantTradeNo": merchant_trade_no,
        "TimeStamp": str(int(datetime.datetime.now().timestamp())),
    }
    params["CheckMacValue"] = generate_check_mac_value(params, HASH_KEY, HASH_IV)
    
    resp = requests.post(
        "https://payment-stage.ecpay.com.tw/Cashier/QueryTradeInfo/V5",
        data=params
    )
    
    # The response is also in QueryString format
    result = dict(urllib.parse.parse_qsl(resp.text))
    return result
```

Response field `TradeStatus`:

| Value | Meaning |
|----|------|
| `0` | Transaction not completed |
| `1` | Payment succeeded |
| `2` | Transaction failed |
| `10200095` | ATM payment deadline has passed |

---

## Refund API

### Credit card refund

```
Endpoint (production): https://payment.ecpay.com.tw/CreditDetail/DoAction
```

| Parameter | Description |
|------|------|
| `MerchantID` | Merchant ID |
| `MerchantTradeNo` | Original order number |
| `TradeNo` | ECPay's transaction number (obtained from the webhook) |
| `Action` | `R` = full refund, `E` = partial refund |
| `TotalAmount` | Refund amount (required for partial refunds) |

```python
def refund_credit_card(merchant_trade_no: str, ecpay_trade_no: str, amount: int = None) -> dict:
    params = {
        "MerchantID": MERCHANT_ID,
        "MerchantTradeNo": merchant_trade_no,
        "TradeNo": ecpay_trade_no,
        "Action": "R" if amount is None else "E",
    }
    if amount is not None:
        params["TotalAmount"] = amount
    
    params["CheckMacValue"] = generate_check_mac_value(params, HASH_KEY, HASH_IV)
    
    resp = requests.post(
        "https://payment.ecpay.com.tw/CreditDetail/DoAction",
        data=params
    )
    result = dict(urllib.parse.parse_qsl(resp.text))
    
    # RtnCode=1 means success
    return result
```

**There is no API for ATM and CVS refunds**. You must:
1. Obtain the customer's bank account number (through a customer service process)
2. Wire the money manually
3. Mark the refund as complete in your system

---

## Common Error Codes

| RtnCode | Error message | Cause and handling |
|---------|---------|-----------|
| `10200047` | CheckMacValue error | Signature error; check the sorting and encoding logic |
| `10200073` | MerchantTradeNo has been used | Duplicate order number; generate a new TradeNo |
| `10200075` | Order amount error | The amount is 0 or in the wrong format |
| `10200095` | Payment period has expired | The ATM payment deadline has passed and the order is no longer valid |
| `10200248` | IP is not allowed | The server IP has not been added to the whitelist in the ECPay back office |

---

## Sandbox Test Credit Cards

| Card number | Expiry | CVV | Purpose |
|------|---------|-----|------|
| `4311952222222222` | Any future month/year | Any | Normal successful transaction |
| `4311952222222230` | Any future month/year | Any | Simulates 3DS verification |
| `4311952222222206` | Any future month/year | Any | Simulates a failed transaction |

Testing ATM: after an order is created, you can simulate the payment manually in the back office, with no need to actually transfer money.

---

## MerchantTradeNo Design Recommendations

ECPay requires the TradeNo to be **globally unique and no longer than 20 characters**. If a customer needs to pay again after a refund, a new number must be used.

```
Format: {prefix}{date}{serial number}
Example: ORD240115001234
     └─ 3 chars ─┘ 6 chars ─┘ 6 chars ─┘ = 15 chars
```

If your system has several services that take payment (orders, add-ons, shipping surcharges), you can distinguish them by prefix:

```
ORD240115000001   ← Regular order
ADD240115000001   ← Add-on purchase
SHP240115000001   ← Shipping surcharge
```

Don't use an auto-increment database ID as the TradeNo. It collides easily and exposes your order volume.
