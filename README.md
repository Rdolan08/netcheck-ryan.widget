# NetCheck Übersicht Widget

Monitors network health and shows:
- Ping (ms)
- Download / Upload (Mbps)
- Public IP
- Wi-Fi SSID
- Local timestamp

## Install

1. Place the folder in `~/Library/Application Support/Übersicht/widgets/netcheck-ryan.widget`.
2. Keep your existing `~/ping_widget_output.sh` if you use one. Otherwise the bundled display script reads the latest complete sample from `~/pinglog.txt`, created by `pinglogger.sh`. No network tests run from the display script.
3. If no samples have been logged yet, the widget shows a waiting message. To use a fixture or alternate log with the script directly, set `NETCHECK_LOG_PATH`.
