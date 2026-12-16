command: "/bin/bash -c 'if [ -x \"$HOME/ping_widget_output.sh\" ]; then exec \"$HOME/ping_widget_output.sh\"; else exec /bin/bash \"$HOME/Library/Application Support/Übersicht/widgets/netcheck-ryan.widget/ping_widget_output.sh\"; fi'"
refreshFrequency: 300000  # every 5 minutes

style: """

  bottom: 90px
  left: 80px
  color: #f2f2f2
  font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, Cantarell, 'Open Sans', 'Helvetica Neue', sans-serif
  font-size: 16px
  background: rgba(20, 20, 20, 0.3)
  padding: 5px 15px
  border-radius: 20px
  box-shadow: 0 4px 12px rgba(0,0,0,0.3)
  line-height: 1.6
  white-space: pre
  .header {
  font-size: 18px;
  font-weight: bold;
  display: block;
  margin-bottom: 0px;
  }
"""

title: "NetCheck by Ryan Dolan"
