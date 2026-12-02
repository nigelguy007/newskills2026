# Value-Added Service Center API Integration Reference

## Choosing a Value-Added Service Center

The main value-added service centers in Taiwan (intermediaries that provide e-invoice APIs):

| Service Center | Market Position | Monthly Fee Structure | Notes |
|----------------|-----------------|-----------------------|-------|
| **ECPay (綠界科技)** | Most widely used, first choice for e-commerce | Varies by plan; some plans have no monthly fee | Also provides payment processing, so integration is convenient |
| **NewebPay (藍新金流)** | E-commerce + mobile payments | Varies by plan | API documentation is older; watch the version |
| **OPay (歐付寶)** | Small and medium e-commerce | Varies by plan | |
| **Uni-President ibon (統一超商 ibon)** | Physical retail channels | Per contract | Suited to physical retail |
| **Greater Taipei Gas system (大台北瓦斯系統)** | Traditional-industry ERP | Per contract | Mostly B2B |

**Selection principle**: If you already use a service center for payment processing, integrate that same provider's e-invoice API first. This reduces the complexity of managing credentials.

---

## Environment Endpoints

ECPay is used as the main example (other service centers are structured similarly):

```
# 測試環境
https://einvoice-stage.ecpay.com.tw/B2CInvoice/{Action}

# 正式環境
https://einvoice.ecpay.com.tw/B2CInvoice/{Action}
```

Direct connection to the Ministry of Finance (used by a small number of large enterprises):
```
# 測試環境
https://wwwtest.einvoice.nat.gov.tw/
# 正式環境
https://www.einvoice.nat.gov.tw/
```

---

## Authentication and Parameter Structure

### AppID Application Process

1. Log in to the Ministry of Finance E-Invoice Integrated Service Platform (`einvoice.nat.gov.tw`) and apply to become an "e-invoice issuing business"
2. Submit the following to your chosen service center: Unified Business Number (統一編號), business registration documents, and expected monthly invoice volume
3. After review, the service center issues: `MerchantID` (merchant ID), `HashKey`, `HashIV`
4. Download the test environment certificate (some service centers require an SSL certificate)

### Signature Generation (CheckMacValue)

All API requests must include a `CheckMacValue` to prevent tampering.

**ECPay signature algorithm (SHA-256):**

```python
import hashlib
import urllib.parse

def generate_check_mac_value(params: dict, hash_key: str, hash_iv: str) -> str:
    # 1. 依參數名稱字母升冪排序
    sorted_params = sorted(params.items(), key=lambda x: x[0].lower())
    
    # 2. 組合成 URL query string 格式
    raw = "&".join(f"{k}={v}" for k, v in sorted_params)
    
    # 3. 前後加上 HashKey / HashIV
    raw = f"HashKey={hash_key}&{raw}&HashIV={hash_iv}"
    
    # 4. URL encode（小寫）
    raw = urllib.parse.quote_plus(raw).lower()
    
    # 5. SHA-256 → 大寫
    return hashlib.sha256(raw.encode("utf-8")).hexdigest().upper()

# 範例
params = {
    "MerchantID": "2000132",
    "TimeStamp": "1700000000",
    "InvoiceDate": "2024-01-15",
    "SalesAmount": "1000",
}
mac = generate_check_mac_value(params, hash_key="ejCk326UnaZWKisg", hash_iv="q9jcZX8Ib9LM8wYk")
```

> **Note**: The URL-encoded string must be converted to lowercase, and the SHA-256 result must be converted to uppercase. Neither step can be omitted.

---

## Core API: Issue an Invoice

### Endpoint

```
POST /B2CInvoice/Issue
Content-Type: application/x-www-form-urlencoded
```

### Required Parameters

| Parameter | Type | Description | Example Value |
|-----------|------|-------------|---------------|
| `MerchantID` | string | Merchant ID | `2000132` |
| `RelateNumber` | string | **Merchant-defined order number**, must be unique | `ORD20240115001` |
| `CustomerID` | string | Buyer's business tax ID (B2B); leave empty for B2C | `12345678` or empty string |
| `CustomerIdentifier` | string | Same as above (B2B); leave empty for consumers | |
| `CustomerName` | string | Buyer name | `王小明` |
| `CustomerEmail` | string | Used to send the e-invoice | `user@example.com` |
| `CarrierType` | string | Carrier type (see table below) | `3J0001` |
| `CarrierNum` | string | Carrier number | `/ABC1234` |
| `Print` | int | Whether to print: `0` no, `1` yes | `0` |
| `Donation` | int | Donation: `0` no, `1` yes | `0` |
| `LoveCode` | string | Donation code (fill in when `Donation=1`) | `168` |
| `SalesAmount` | int | **Tax-inclusive** total amount (integer, NT$) | `1050` |
| `TaxType` | string | Tax type (see table below) | `1` |
| `TaxRate` | int | Tax rate (integer) | `5` |
| `TaxAmount` | int | Tax amount | `50` |
| `Items` | JSON array | Line item details (see below) | |
| `InvType` | string | Invoice type: `07` general tax | `07` |
| `vat` | int | `1` tax-inclusive, `0` tax-exclusive | `1` |
| `TimeStamp` | int | Unix timestamp | `1700000000` |
| `CheckMacValue` | string | Signature | |

### Carrier Type Codes

| `CarrierType` Value | Carrier | `CarrierNum` Format |
|---------------------|---------|---------------------|
| `""` (empty string) | No carrier (paper or membership) | Empty string |
| `1` | Membership carrier (merchant-defined) | Merchant-defined format |
| `2` | Citizen Digital Certificate (自然人憑證) | 2 letters + 14 digits |
| `3` | Mobile barcode (手機條碼) | `/` + 7 alphanumeric characters (8 characters total) |

### Items Line Item Format

```json
[
  {
    "ItemSeq": 1,
    "ItemName": "商品A",
    "ItemCount": 2,
    "ItemWord": "個",
    "ItemPrice": 500,
    "ItemTaxType": "1",
    "ItemAmount": 1000,
    "ItemRemark": ""
  }
]
```

- `ItemAmount` = `ItemCount × ItemPrice` (tax-inclusive)
- The sum of `ItemAmount` across all items must equal `SalesAmount` (otherwise the API returns an error)

### Tax Type Codes

| `TaxType` | Description |
|-----------|-------------|
| `1` | Taxable (standard 5%) |
| `2` | Zero-rated |
| `3` | Tax-exempt |
| `9` | Mixed tax rates (one invoice contains items with different tax rates) |

### Complete Request Example (Python)

```python
import requests
import time
import json
from urllib.parse import urlencode

MERCHANT_ID = "2000132"
HASH_KEY = "ejCk326UnaZWKisg"
HASH_IV  = "q9jcZX8Ib9LM8wYk"
API_URL  = "https://einvoice-stage.ecpay.com.tw/B2CInvoice/Issue"

items = [
    {
        "ItemSeq": 1,
        "ItemName": "商品A",
        "ItemCount": 2,
        "ItemWord": "個",
        "ItemPrice": 500,
        "ItemTaxType": "1",
        "ItemAmount": 1000,
        "ItemRemark": "",
    }
]

params = {
    "MerchantID":          MERCHANT_ID,
    "RelateNumber":        "ORD20240115001",
    "CustomerID":          "",
    "CustomerIdentifier":  "",
    "CustomerName":        "王小明",
    "CustomerAddr":        "",
    "CustomerPhone":       "",
    "CustomerEmail":       "user@example.com",
    "ClearanceMark":       "",
    "Print":               "0",
    "Donation":            "0",
    "LoveCode":            "",
    "CarrierType":         "3",
    "CarrierNum":          "/ABC1234",
    "TaxType":             "1",
    "SalesAmount":         "1050",
    "InvoiceRemark":       "",
    "Items":               json.dumps(items),
    "InvType":             "07",
    "vat":                 "1",
    "TimeStamp":           str(int(time.time())),
}

params["CheckMacValue"] = generate_check_mac_value(params, HASH_KEY, HASH_IV)

response = requests.post(API_URL, data=params)
result = response.json()

# 成功回應
# {
#   "RtnCode": 1,
#   "RtnMsg": "開立發票成功",
#   "InvoiceNo": "AB12345678",
#   "InvoiceDate": "2024-01-15",
#   "RandomNumber": "1234"
# }
```

### Success Response Fields

| Field | Description |
|-------|-------------|
| `RtnCode` | `1` = success; anything else = error code |
| `InvoiceNo` | Invoice number assigned by the MOF (Ministry of Finance) (track + number, 10 characters in total) |
| `InvoiceDate` | Invoice date (`yyyy-MM-dd`) |
| `RandomNumber` | 4-digit random code (used for prize redemption, **be sure to store it**) |

**`InvoiceNo` + `InvoiceDate` + `RandomNumber` must be stored in the database together.** Prize redemption and voiding both require all three values.

---

## Core API: Void an Invoice

### Endpoint

```
POST /B2CInvoice/Invalid
```

### Parameters

| Parameter | Description |
|-----------|-------------|
| `InvoiceNo` | Invoice number |
| `InvoiceDate` | Invoice date |
| `Reason` | Reason for voiding (in Chinese, maximum 20 characters) |
| `TimeStamp` | Unix timestamp |
| `CheckMacValue` | Signature |

### Voiding Restrictions

- **An invoice can only be voided within the same bimonthly period**
- Taiwan invoice periods: Jan–Feb, Mar–Apr, May–Jun, Jul–Aug, Sep–Oct, Nov–Dec
- For a different period, you must use an "allowance note" (折讓單) instead (the `Allowance` API), which is a more complicated process

```python
def get_invoice_period(date: str) -> str:
    """回傳發票期別，例如 '11301' 代表 113 年 1-2 月"""
    from datetime import datetime
    d = datetime.strptime(date, "%Y-%m-%d")
    roc_year = d.year - 1911
    period = (d.month - 1) // 2 + 1  # 1~6
    return f"{roc_year:03d}{period:02d}"

# 判斷是否可以直接作廢
def can_void(invoice_date: str, today: str) -> bool:
    return get_invoice_period(invoice_date) == get_invoice_period(today)
```

---

## Core API: Query an Invoice

```
POST /B2CInvoice/GetIssue

params: MerchantID, RelateNumber (商店訂單號), TimeStamp, CheckMacValue
```

The response includes `InvoiceNo`, `InvoiceStatus` (`1` = valid, `2` = voided), the amount, and more.

**When to use it**: After issuing an invoice, if your system did not receive the response correctly (timeout, network interruption), query by `RelateNumber` to confirm whether the invoice was issued.

---

## Mobile Barcode Validation API

After scanning a consumer's mobile barcode at a POS or checkout page, **you must first verify that the barcode is valid** before issuing the invoice.

### Endpoint

```
POST /B2CInvoice/CheckBarcode
```

### Parameters

| Parameter | Description |
|-----------|-------------|
| `BarCode` | Mobile barcode (`/` + 7 characters, 8 characters total) |

### Response

```json
{
  "RtnCode": 1,
  "RtnMsg": "查詢成功",
  "IsExist": "Y"
}
```

- `IsExist: "Y"` → the barcode is valid and the invoice can be issued
- `IsExist: "N"` → the barcode is invalid; prompt the consumer to scan again or use another method

**Do not skip this validation step.** If you issue an invoice directly with an invalid barcode, the consumer's invoice will not be linked to their account, and they cannot be notified of any invoice prize.

---

## Donation Code Validation API

```
POST /B2CInvoice/CheckLoveCode

params: LoveCode (3-7 位數字)
```

Response: `IsExist: "Y"` / `"N"`.

This must also be validated before issuing, to avoid donating to an organization that does not exist.

---

## Common Error Codes

| `RtnCode` | Description | How to Handle |
|-----------|-------------|---------------|
| `1` | Success | — |
| `10000048` | Duplicate `RelateNumber` | An invoice has already been issued for this order number; query first, then decide whether to reissue |
| `10000049` | Insufficient invoice track numbers | **Apply to the Ministry of Finance for additional tracks immediately**; this is the most critical situation |
| `10000052` | Amount mismatch (item sum ≠ total amount) | Check the sum of `ItemAmount` |
| `10000060` | Invalid mobile barcode format | Confirm the format is `/` + 7 alphanumeric characters (case-sensitive) |
| `10000066` | Void deadline exceeded | Use the allowance note process instead |
| `10000085` | `CheckMacValue` error | Check the signature algorithm, especially the case of the URL encoding |
| `10100009` | AppID / certificate problem | Contact the service center to confirm the account status |

---

## Invoice Track (Number Range) Management

This is the step most easily overlooked, and the one with the most serious consequences.

### Invoice Track Application Process

1. Log in to the Ministry of Finance platform → "Invoice Track Number Application"
2. Fill in the application period (bimonthly) and the expected invoice volume
3. Review usually takes 1-3 business days
4. Once approved, the tracks sync to the service center automatically

### Monitoring Remaining Tracks

```python
# 綠界查詢剩餘字軌 API
POST /B2CInvoice/GetWordSetting

# 回應包含每個字軌的 StartNo, EndNo, UsedNo
# 剩餘量 = EndNo - UsedNo

def remaining_invoices(start: int, end: int, used: int) -> int:
    return end - (start + used - 1)

# 建議：剩餘量低於 500 張時自動告警
ALERT_THRESHOLD = 500
```

**Add monitoring of remaining track numbers to your daily schedule, and send a Slack / Email alert when the threshold is reached.** Once the tracks run out, you cannot issue invoices at all, and applying for more takes 1-3 days.

---

## Daily Reconciliation Process

### Ministry of Finance Platform Query API (Direct Connection)

Service centers usually also offer "batch query" or "reconciliation report" features, but the Ministry of Finance platform is the final authority.

Reconciliation logic:

```python
from datetime import date, timedelta

def daily_reconciliation(issued_by_system: list[dict], issued_by_mof: list[dict]):
    """
    issued_by_system: 系統資料庫中當日開立的發票
    issued_by_mof: 從財政部 / 加值中心拉取的當日發票清單
    """
    system_set = {inv["invoice_no"] for inv in issued_by_system}
    mof_set    = {inv["invoice_no"] for inv in issued_by_mof}
    
    only_in_system = system_set - mof_set  # 系統有但 MOF 沒有 → 開立失敗但系統記錄了
    only_in_mof    = mof_set - system_set  # MOF 有但系統沒有 → 嚴重，需立即調查
    
    if only_in_system:
        alert(f"以下發票系統有記錄但 MOF 未收到：{only_in_system}")
    
    if only_in_mof:
        alert(f"嚴重：MOF 有以下發票但系統無記錄：{only_in_mof}")
    
    return {
        "matched": len(system_set & mof_set),
        "only_in_system": list(only_in_system),
        "only_in_mof": list(only_in_mof),
    }
```

The `only_in_mof` case usually means the system did not handle the response correctly after a network timeout, but the MOF had already registered the invoice. Use the `GetIssue` API to check each one and update the system records.

---

## Environment Switchover Checklist

Settings that are easy to miss when switching from the test environment to production:

```python
# config.py
ENVIRONMENT = "production"  # "staging" | "production"

ECPAY_CONFIG = {
    "staging": {
        "merchant_id": "2000132",
        "hash_key": "ejCk326UnaZWKisg",
        "hash_iv":  "q9jcZX8Ib9LM8wYk",
        "api_base": "https://einvoice-stage.ecpay.com.tw",
    },
    "production": {
        "merchant_id": "<正式商店代號>",
        "hash_key": "<正式 HashKey>",
        "hash_iv":  "<正式 HashIV>",
        "api_base": "https://einvoice.ecpay.com.tw",
    },
}

config = ECPAY_CONFIG[ENVIRONMENT]
```

Before switching, confirm:
- [ ] `MerchantID` has been changed to the production ID
- [ ] `HashKey` / `HashIV` have been changed to the production keys
- [ ] The API base URL points to the production environment
- [ ] Production invoice tracks have been applied for and approved
- [ ] The database connection points to the production environment (to avoid test data getting mixed in)
