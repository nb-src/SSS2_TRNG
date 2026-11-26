#!/usr/bin/env bash
set -euo pipefail

# https://pynq.readthedocs.io/en/v2.6.1/getting_started/network_connection.html

# static ip addresses for ethernet connection
LAPTOP_IP="192.168.2.1/24"
BOARD_IP="192.168.2.99"

interfaces=()

# find physical ethernet interfaces excluding wifi
for dev in /sys/class/net/*; do
    if [[ -e "$dev/device" && ! -d "$dev/wireless" && ! -e "$dev/phy80211" ]]; then
        # interface type 1 represents ethernet
        if [[ "$(cat "$dev/type")" == "1" ]]; then
            interfaces+=("${dev##*/}")
        fi
    fi
done

# select first or prompt user when multiple
case ${#interfaces[@]} in
    0)
        echo "No Ethernet interfaces found."
        exit 1
        ;;
    1)
        iface="${interfaces[0]}"
        ;;
    *)
        echo "Select an Ethernet interface:"
        select iface in "${interfaces[@]}"; do
            [[ -n "$iface" ]] && break
        done
        ;;
esac

# track whether script added ip address
added_ip=false

# remove only ip address added by us
cleanup() {
    if [[ "$added_ip" == true ]]; then
        # check interface still exist
        if [[ ! -e "/sys/class/net/$iface" ]]; then
            echo "Interface disconnected. No cleanup needed."
            return 0
        fi

        # check temp ip still exists
        if ! ip -o -4 addr show dev "$iface" | awk '{print $4}' | grep -Fxq "$LAPTOP_IP"; then
            echo "Temporary IP already removed."
            return 0
        fi

        # remove tmp ip
        if sudo ip addr del "$LAPTOP_IP" dev "$iface"; then
            echo "Removed temporary IP configuration from $iface."
        else
            echo "Could not remove temporary IP configuration." >&2
        fi
    fi
}

# run cleanup on exit/interruption
trap cleanup EXIT
trap 'exit 130' INT
trap 'exit 143' TERM

# enable ethernet inferface
sudo ip link set "$iface" up

# assign static ip if not already configured
if ! ip -o -4 addr show dev "$iface" | awk '{print $4}' | grep -Fxq "$LAPTOP_IP"; then
    sudo ip addr add "$LAPTOP_IP" dev "$iface"
    added_ip=true
fi

echo "Configured $iface with $LAPTOP_IP"
echo "Checking board connection..."

# check reachability
if ping -c 4 -W 2 "$BOARD_IP"; then
    echo "Board is reachable!"
    echo "Open http://$BOARD_IP in your browser."
else
    echo "Board is unreachable. Check the cable and boot status."
fi

# keep config active until exit
echo
read -rp "Press Enter to remove the temporary configuration..."
