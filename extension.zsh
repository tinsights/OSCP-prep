#
# ADDITIONS REQUIRING SYNC
#

# clipboard alias
alias clip='xclip -selection clipboard'

# Function to set the target IP globally (writes to a hidden file)
setboxip() {
    echo "$1" > ~/.htb_ip
    export IP="$1"
    echo "Target IP set to: $IP"
}

# Alias to quickly grab the IP in any NEW or existing tab
# Use it like: nmap $IP or ping $(target)
alias target='cat ~/.htb_ip 2>/dev/null'
export BOX=$(cat ~/.htb_ip 2>/dev/null)
