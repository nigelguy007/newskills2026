# LINE Official Account Setup Guide

## Choosing an Account Type

LINE OA comes in three verification levels, which affect features and fees:

| Type | Eligibility | Searchable | Official verification badge |
|------|-------------|-----------|---------------------------|
| Unverified account | Anyone can apply | No | No |
| Verified account | Business registration required | Yes | Blue shield |
| Premium account | By LINE invitation only | Yes | Green shield |

**Decision rule**: E-commerce businesses should always apply for a verified account. An unverified account cannot be found in search, which means giving up organic traffic.

## Calculating Messaging Plan Costs

LINE OA uses a "free quota + overage billing" model (Taiwan plans, 2024):

| Plan | Monthly fee | Free messages per month | Overage price |
|------|------------|------------------------|---------------|
| Light | Free | 500 messages | Cannot buy more (hard cap) |
| Basic | NT$888 | 4,000 messages | NT$0.20/message |
| Advanced | NT$2,888 | 25,000 messages | NT$0.15/message |

**Formula**:

```
Monthly message cost = monthly fee + MAX(0, monthly messages sent - free quota) × overage price
```

**Worked example**: 2,000 friends, 3 broadcasts per month (60% reach rate):

```
Reach per broadcast = 2,000 × 60% = 1,200 people
Monthly messages sent = 1,200 × 3 = 3,600 messages

Light plan: exceeds the 500-message cap, messages cannot be sent → not usable
Basic plan: NT$888 + (3,600 - 4,000) = NT$888 (no overage)
Advanced plan: NT$2,888 (far more than needed, wasteful)

→ Choose the Basic plan
```

**Upgrade trigger**: When `monthly messages sent > 4,000` and `overage fees > NT$2,000`, upgrading to the Advanced plan is more cost-effective.

Break-even calculation:
```
4,000 + X messages on Basic = NT$888 + X × 0.20
25,000 messages on Advanced = NT$2,888

888 + X × 0.20 = 2,888
X = 10,000

→ When monthly messages sent exceed 14,000, upgrade to the Advanced plan.
```

## Account Creation Process

### Step 1: Apply for a Verified Account

1. Go to [LINE Business ID](https://account.line.biz/login) and log in with your personal LINE account
2. Select "Create a LINE Official Account" → choose "General business" as the account category
3. After filling in the basic information, you will enter LINE Official Account Manager (OA Manager)
4. In the left menu, go to "Account settings" → "Verification application" and upload:
   - Company registration certificate (business registration or company license)
   - Front of the responsible person's ID card
   - Description of main products or services (within 200 characters)

Review time: 3-10 business days. The account can be used normally during review, but the verification badge is not displayed.

### Step 2: Basic Settings

After entering OA Manager, complete the following in order:

**Account information**
- Profile picture: 800×800px, brand logo (avoid text that is too small)
- Background image: 1080×878px
- Status message: within 24 characters, showing current promotions or service hours (e.g., "Mon-Sat 10:00-20:00 online support")

**Privacy settings**
- When a friend is added: set either "Auto-reply" or "Webhook" (choose one, not both)
- If you use a chatbot, **you must turn off LINE's built-in auto-reply** and use Webhook instead; otherwise the bot's replies will collide with the built-in auto-reply

### Step 3: Rich Menu Setup

The Rich Menu is the navigation core of an OA, appearing at the bottom of the chat window.

**Size specifications**:

| Layout | Width × Height | Cell options |
|--------|---------------|--------------|
| Large | 2500 × 1686px | 2, 3, 4, 6 cells |
| Small | 2500 × 843px | 2, 3, 4, 6 cells |

**Recommended layout (6-cell large version for e-commerce)**:

```
┌─────────────┬─────────────┬─────────────┐
│  🛍️ 商品目錄  │  📦 我的訂單  │  🎁 優惠活動  │
├─────────────┼─────────────┼─────────────┤
│  ❓ 常見問題  │  💬 聯絡客服  │  👤 會員中心  │
└─────────────┴─────────────┴─────────────┘
```

(The cell labels are, in order: Product Catalog, My Orders, Promotions; FAQ, Contact Support, Member Center.)

Each cell is assigned one "action":
- **Text**: sends preset text to the chatbot (e.g., tapping "Product Catalog" → sends "#商品目錄")
- **Link**: opens a LIFF app or external URL
- **Collapse**: hides the Rich Menu (rarely used)

**Why use text actions instead of linking directly**: The chatbot can record which menu item the user triggered, making analysis easier; direct links cannot be tracked.

## Webhook Integration

To connect a chatbot (self-built or third-party), you need to set up a Webhook.

**Setup path**: OA Manager → "Messaging settings" → "Webhook" → enter your Webhook URL → "Verify"

LINE requires the Webhook URL to be:
- HTTPS (TLS 1.2+)
- Backed by a valid certificate (self-signed is not accepted)
- Responding in < 1 second (LINE does not retry after a timeout)

**Verification flow**: LINE sends a POST request with `{"events":[]}`, and your server must return `200 OK`.

Basic Webhook handling example (Python / Flask):

```python
from flask import Flask, request, abort
import hmac, hashlib, base64, json

app = Flask(__name__)
CHANNEL_SECRET = "your_channel_secret"
CHANNEL_ACCESS_TOKEN = "your_channel_access_token"

def verify_signature(body: bytes, signature: str) -> bool:
    expected = base64.b64encode(
        hmac.new(CHANNEL_SECRET.encode(), body, hashlib.sha256).digest()
    ).decode()
    return hmac.compare_digest(expected, signature)

@app.route("/webhook", methods=["POST"])
def webhook():
    signature = request.headers.get("X-Line-Signature", "")
    body = request.get_data()

    if not verify_signature(body, signature):
        abort(400)

    events = json.loads(body)["events"]
    for event in events:
        if event["type"] == "message" and event["message"]["type"] == "text":
            handle_text(event)

    return "OK", 200

def handle_text(event):
    text = event["message"]["text"]
    reply_token = event["replyToken"]
    # Your bot logic
    reply(reply_token, f"Received: {text}")
```

**Security note**: Always verify `X-Line-Signature`. A Webhook that does not verify it is effectively a public API, and anyone can forge LINE events.

## LIFF (LINE Front-end Framework)

LIFF lets you open custom web pages inside LINE, blending into the LINE interface, and lets you obtain the user's LINE UID directly.

**When to use**:
- Product detail pages (can show more information than a Flex Message)
- Checkout pages (LINE Pay integration)
- Member data entry forms

**Creating a LIFF App**:

1. Go to the [LINE Developers Console](https://developers.line.biz/)
2. Select your Provider → create or select a Channel (type: LINE Login)
3. In the left menu, go to "LIFF" → "Add" and fill in:
   - LIFF App name
   - Size: `Full` (full screen) / `Tall` (3/4) / `Compact` (half height)
   - Endpoint URL: your HTTPS web page

After creation you get a LIFF ID (format: `1234567890-xxxxxxxx`). The LIFF URL format is:

```
https://liff.line.me/{liff-id}
```

**Getting the user UID inside LIFF**:

```javascript
import liff from '@line/liff';

await liff.init({ liffId: 'your-liff-id' });

if (!liff.isLoggedIn()) {
  liff.login();
}

const profile = await liff.getProfile();
console.log(profile.userId);   // LINE UID, used to match OA friend records
console.log(profile.displayName);
```

## LINE Pay Integration

LINE Pay is the in-chat payment method with the highest conversion rate in Taiwan, and suits LIFF checkout pages.

**Requirements**: A verified OA + a completed LINE Pay merchant application (reviewed separately, about 2 weeks)

**Payment flow**:

```
1. The user confirms the order in LIFF
2. Your backend calls the LINE Pay Request API → gets paymentUrl
3. The frontend redirects to paymentUrl (opens the native payment page inside LINE)
4. The user completes payment → LINE Pay redirects back to your confirmUrl
5. Your backend calls the LINE Pay Confirm API → completes the charge
6. Send an order confirmation Flex Message to the user
```

**Test environment**: LINE Pay provides a Sandbox. For testing, use the Sandbox Channel ID/Secret and change the URL to `https://sandbox-api-pay.line.me`.

## Common Errors and Troubleshooting

| Error | Cause | Fix |
|------|------|------|
| Webhook verification fails | Server response is not 200, or a certificate problem | Confirm the HTTPS certificate is valid and the server is reachable from outside |
| Message sent but user did not receive it | User blocked the OA or is not a friend | Check friend status via the API |
| Rich Menu not displayed | Not set as the "default menu" | In OA Manager, confirm the menu status is "In use" |
| Auto-reply conflicts with bot | LINE's built-in reply not turned off | OA Manager → Messaging settings → disable auto-reply and Greeting message |
| Reply Token invalid | A Reply Token can be used only once and is valid for 30 seconds | Reply immediately after receiving the event; use the Push API to send proactively |
| Monthly message overage | Broadcast reach was not estimated | Estimate in advance with the cost formula above; consider splitting broadcasts into batches |

## Friend Count Growth Strategies

**Offline referral**:
- Place a "Add us as a friend for a discount" QR code stand at the checkout counter
- Include a QR code card in the packaging (incentive for repeat purchases)

**Online referral**:
- Use the "Add friend" click objective for ads; CPA is 30-50% lower than a "website click" objective (actual results vary by industry)
- Place an add-friend banner on the official website, triggered after a 30-second stay or when an item is added to the cart

**Note**: An inflated friend count is meaningless. A block rate > 20% means the welcome message or follow-up messages are too intrusive; improve content quality first instead of continuing to buy traffic.

Block rate calculation:
```
Block rate = number of users who blocked / total historical friend adds × 100%
Net friends = total friend adds - blocked - unfriended
```

Skipped: nothing; I did not verify the 2024 Taiwan pricing or LINE's current policies, so they carry over from the source as-is. Note that the break-even math in the source is not self-consistent: the 10,000 extra messages figure follows from NT$888 + X × 0.20 = NT$2,888, and the Basic plan's 4,000-message free quota means the 14,000 total (4,000 + 10,000) is only right if the quota is counted separately from the fee. I left it unchanged.
