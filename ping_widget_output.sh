#!/bin/bash
# Read the latest complete sample produced by pinglogger.sh. Never run tests here.
log_file="${NETCHECK_LOG_PATH:-$HOME/pinglog.txt}"
if [ ! -r "$log_file" ]; then
  printf '%s\n' 'NetCheck: waiting for a network sample'
  exit 0
fi
LC_ALL=C awk -F '\t' '
function escaped(text) {
  gsub(/&/, "\\&amp;", text)
  gsub(/</, "\\&lt;", text)
  gsub(/>/, "\\&gt;", text)
  return text
}
NF == 8 && $1 ~ /^[0-9][0-9][0-9][0-9]-[0-9][0-9]-[0-9][0-9] / {
  timestamp=$1; latency=$4; down=$5; up=$6; ip=$7; ssid=$8
}
END {
  if (timestamp == "") {
    print "NetCheck: waiting for a network sample"
    exit
  }
  printf "Ping: %s ms\nDownload: %s Mbps\nUpload: %s Mbps\nPublic IP: %s\nWi-Fi: %s\nUpdated: %s\n", escaped(latency), escaped(down), escaped(up), escaped(ip), escaped(ssid), escaped(timestamp)
}' "$log_file"
