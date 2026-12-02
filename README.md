# ⚡ Thndr Radar

**A desktop radar for your EGX stocks:** realtime prices (Thndr's own live feed), RSI signals, ready-made trade plans (buy zone, stop-loss, targets), order book, trades, and desktop alerts. Your portfolio comes straight from your Thndr account, and there are plain-Arabic explanations (اشرح) for beginners.

> ⚠️ **Unofficial.** Not affiliated with or endorsed by Thndr. It uses the community [thndr-mcp](https://github.com/armaaar/thndr-mcp) CLI, which talks to Thndr's private web API and may break at any time. Using an unofficial client may breach your broker's terms.
> **Not financial advice.** Every signal and level comes from simple, transparent rules over recent prices. Nothing here is a prediction. Check everything in the official app before acting.

## Screenshots

**English · light**: net worth, your stocks first (P&L, average price, advice for your position), then the stocks you watch.
![Watchlist in English, light mode](docs/screenshots/main.png)

**العربية (من اليمين للشمال)**: the whole app in Arabic, with the layout mirrored.
![Watchlist in Arabic, right-to-left](docs/screenshots/arabic.png)

| Dark mode + stock sidebar (trade plan, live chart) | Suggestions: short term · مضاربة and long term · استثمار |
|---|---|
| ![Dark mode with the stock sidebar](docs/screenshots/dark.png) | ![Suggestions tab](docs/screenshots/suggestions.png) |
| **Suggestions in Arabic · dark** | **Order book with buyer/seller pressure** |
| ![Suggestions in Arabic, dark mode](docs/screenshots/suggestions-ar-dark.png) | ![Order book](docs/screenshots/book.png) |
| **اشرح: plain-Arabic explanations with the stock's numbers** | **Profile menu: account, notifications, phone, theme, language** |
| ![Arabic explanation of the trade plan](docs/screenshots/explain.png) | ![Profile menu](docs/screenshots/menu.png) |

<sub>All screenshots use a made-up demo portfolio (holdings, average prices, cash, alerts and history are fake). No real account data is shown.</sub>

## Features

- **Net worth card (Thndr-style)**
  - Net worth in EGP with total return and today's change in green or red, updating live.
  - Stocks value, invested amount, cash, buying power, and a colour bar of how your portfolio is split.
  - An eye button blurs all amounts when someone is looking at your screen.
- **Watchlist**
  - Company logos from Thndr.
  - For each stock you own: profit or loss in EGP and %, plus your average price and number of shares.
  - Price, change, RSI(14) with a 30-day sparkline, 50-day average and trend.
  - Prices update live every 5 s while the market is open.
  - Stocks you own sync from Thndr and show your average buy price.
- **Signal now**: BUY when RSI < 30, SELL when RSI > 70, HOLD otherwise. Each signal comes with the reason.
- **Trade plan per stock**
  - **Buy zone:** just above the nearest support (recent 20/60-day low).
  - **Stop-loss:** one typical daily move below support.
  - **Targets:** the nearest resistance above (recent highs, 50-day average).
  - **Risk/reward:** the possible gain to Target 1 compared with the possible loss to the stop-loss.
  - No buy zone is suggested while a stock is making fresh lows.
- **Alerts**
  - Desktop notifications (and optional Telegram) when RSI or the 50-day average is crossed.
  - Your own per-stock price/RSI alerts, or the plan's levels in one click.
  - An alerts log of everything that fired.
- **Stock sidebar**
  - Thndr-style price chart (1D–5Y) with volume, crosshair and plan levels.
  - Key stats: open/high/low, volume, P/E, dividend yield, 52-week range.
  - Order book with buyer/seller pressure, plus the latest trades.
  - Your buy history and a hold / average down / take profit / reduce suggestion.
- **Realtime prices** from Thndr's live feed (the one ThndrX uses), pushed into the window. Everything else refreshes every 30 s.
- **Backtest** for every stock: how the RSI and trade-plan rules did over ~2 years, compared with just holding. It tells you when not to trust the signals.
- **Dividends** (cash and bonus shares, with your expected amount) and **news** (English or Arabic) in the stock sidebar.
- **More alerts:** volume spikes (≥ 2× normal), news on stocks you own, a daily summary after the close, and a warning when your Thndr login expires.
- **Sort and filter** the watchlist (my stocks, BUY/SELL, volume spikes; by P&L, RSI, change…).
- **Net-worth history**, recorded once a day and charted in the card.
- **Phone access (optional):** open the app on your phone over the same Wi-Fi with a secret QR link. It's off by default, can only be turned on from the computer, and making a new link locks out old ones.
- **Suggestions tab**: short-term (مضاربة: days to weeks) and long-term (استثمار: months to years) picks.
  - Built from Thndr's screeners, charts (trend, RSI, volume, breakout, backtest), ThndrX sector ratings, dividends and news.
  - Each pick shows its entry, stop-loss and target (or buy zone), plus every ✓/✗ reason.
  - Expert/analyst content (Thndr's paid advisory) is not available to the app.
- **One answer per stock**: for stocks you own, *Signal now* is the advice for **your position** (Sell / Take profit / Average down / Wait / Hold). It's the same everywhere: the table, the sidebar and the alerts.
- **Automatic alerts for every stock on the list**, with no setup: the buy zone is reached, the stop-loss is hit, Target 1 is reached, the price is back to your average, or the advice for your position changes.
- **🔔 Bell** with unread alerts. **Phone push** via the free ntfy app (or Telegram), set up from the app.
- **Your stocks first** (newest buy on top), then the stocks you watch, in separate sections.
- **العربية / English** with a full right-to-left layout. Hover over *Signal now*, *RSI* and *Trend* for Arabic explanations.
- **Dark / light mode** and all settings live in the **profile menu** in the top bar.
- **اشرح buttons** explain every section in simple Egyptian Arabic, using the stock's real numbers.

## Download

Get the latest installers from **[Releases](https://github.com/TheGeekyM/thndr-radar/releases/latest)**. Node.js and the thndr CLI are bundled.

- **Ubuntu / Debian:** `sudo apt install ./thndr-radar_*_amd64.deb`, then open **Thndr Radar** from the app menu. Stop the background server with `thndr-radar --stop`.
- **Windows 10/11:** run `ThndrRadar-Setup-*.exe`. No admin rights are needed, and it adds Start-menu and desktop shortcuts. The installer isn't code-signed, so SmartScreen may warn you: click *More info*, then *Run anyway*.

Your data is stored in `~/.config/thndr-radar` (Linux) or `%APPDATA%\ThndrRadar` (Windows).

## Run from source

### Requirements

- Linux desktop (tested on GNOME) or macOS, with Google Chrome, Chromium or Edge for the app window (otherwise it opens in your default browser)
- Node.js 20+, git
- A Thndr account. The underlying ThndrX web platform requires a *Thndr Trader* subscription.

### Setup

```sh
git clone https://github.com/TheGeekyM/thndr-radar
cd thndr-radar
./setup.sh      # builds the thndr CLI into vendor/ and adds "Thndr Radar" to your app menu (macOS: ~/Applications)
./start.sh      # or open it from the app menu
```

Then click **Log in to Thndr**:
1. Enter your email and the 6-digit code Thndr sends you.
2. Approve the login in the Thndr app by scanning the QR code shown.

Google/Apple sign-in accounts can paste a browser session instead.

The server keeps running after you close the window, so alerts keep coming. Stop it with:

```sh
./start.sh --stop
```

## Telegram (optional)

Put your bot token and chat id in `config.json` (created on first run):

```json
{ "telegramToken": "123:ABC…", "telegramChat": "123456789" }
```

## How it works

| File | What |
|---|---|
| `alerts.mjs` | Indicators (RSI, SMA, support/resistance), signals, trade plan and advice rules. Self-test: `node alerts.mjs --test` |
| `app.mjs` | Local server on `127.0.0.1:7777`: scheduler, notifications, Thndr calls through the CLI, JSON API |
| `index.html` | The whole UI, one file with no frameworks and no build step |
| `start.sh` / `setup.sh` | Launcher and one-time setup (from source) |
| `packaging/` | `.deb` and Windows installer builds; `.github/workflows/release.yml` builds, tests and publishes both on every `v*` tag |

- Full refresh runs every 15 min during EGX hours (Sun–Thu 10:00–15:00 Cairo).
- Live prices, the order book and trades are fetched only while the window is open.
- The server only accepts requests from its own page: Host check, plus JSON-only POSTs (blocks CSRF and DNS rebinding).

## Privacy

Everything runs on your machine. Your Thndr session lives in `~/.config/thndr-mcp/session.json` (keep it private). Your watchlist, alerts and log stay in local files that are git-ignored. Nothing is sent anywhere except to Thndr, and to Telegram if you configure it.

## License

MIT. See [LICENSE](LICENSE). The thndr-mcp CLI it installs is Apache-2.0 and belongs to its authors.
