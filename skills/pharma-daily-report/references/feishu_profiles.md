# Feishu (Lark) CLI Daily Report Sending Configuration

## Checking and Installing lark-cli

```bash
# Check whether it is already installed
which lark-cli

# If not installed
npm install -g @larksuite/cli
```

## Login

```bash
# Log in (scan the QR code in the browser)
lark-cli auth login --recommend
```

## Proxy Note

Feishu (Lark) is a China-based service, so you **must** disable the proxy before calling lark-cli:

```bash
LARK_CLI_NO_PROXY=1 lark-cli <subcommand> ...
```

Otherwise the request goes through the circumvention proxy and fails.

## Finding the Feishu chat_id

Sending the daily report requires a `chat_id` (starting with `oc_`):

```bash
# List recent conversations with messages
LARK_CLI_NO_PROXY=1 lark-cli im +chat-search --query " " --page-size 20
```

- To send to **yourself**: find "<your name>'s Feishu Assistant"; that chat_id is your own conversation
- To send to a **group**: search by the group name

## Test Sending

```bash
LARK_CLI_NO_PROXY=1 lark-cli --profile <profile name> im +messages-send \
  --chat-id "oc_xxx" \
  --text "Test message"
```

To send markdown:

```bash
LARK_CLI_NO_PROXY=1 lark-cli --profile <profile name> im +messages-send \
  --chat-id "oc_xxx" \
  --markdown "**Bold** test"
```

## Common Errors

| Error code | Meaning | Fix |
|--------|------|------|
| 230002 | Bot/User not in chat | Use a different chat_id (the bot is not in the Feishu Assistant group, so it cannot send there); use a P2P conversation or a group chat |
| need_user_authorization | Token expired | Re-authorize with `lark-cli auth login --recommend` |
| timeout / proxy error | Proxy problem | Check that `LARK_CLI_NO_PROXY=1` is taking effect |

## Profile Management

```bash
# List all profiles
lark-cli profile list

# Switch the default
lark-cli profile use <profile name>
```
