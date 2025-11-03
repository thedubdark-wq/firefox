version: "3.8"

services:
  firefox-novnc:
    image: jlesage/firefox
    container_name: firefox-novnc
    environment:
      - USER_ID=0
      - GROUP_ID=0
      - TZ=Asia/Bangkok
      - VNC_PASSWORD=1379
      - DISPLAY_WIDTH=1920
      - DISPLAY_HEIGHT=1080
      - KEEP_APP_RUNNING=1
    ports:
      - 5800:5800    # noVNC web interface (http://localhost:5800)
      - 5900:5900    # optional: VNC port
    volumes:
      - /tmp/firefox_profile:/config
    restart: unless-stopped
