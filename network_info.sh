#!/bin/bash
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
CYAN='\033[0;36m'
NC='\033[0m'

print_header() {
    echo -e "${BLUE}"
echo "======================================="
echo "     LINUX NETWORK INFORMATION TOOL    "
echo "======================================="
echo  -e "${NC}"
}


system_info() {
echo -e "${GREEN}"
echo "***********SYSTEM INFORMATION**********"
echo -e "${NC}"

echo -e "${CYAN}Hostname : ${NC}$(hostname)"
echo -e "${CYAN}Current User: ${NC}$(whoami)"
echo -e "${CYAN}Operating System : ${NC}$(uname -o)"
echo -e "${CYAN}Kernal Version : ${NC}$(uname -r)"
echo -e "${CYAN}Currrent Date and Time : ${NC}$(date)"
}

network_info() {
echo ""
echo -e "${GREEN}"
echo "***********NETWORK INFORMATION*********"
echo -e "${NC}"
echo -e "${CYAN}Private IP Address : ${NC}"
hostname -I
echo ""
echo -e "${CYAN}Public IP Address : ${NC}"
PUBLIC_IP=$(curl -s ifconfig.me)
if [ -n "$PUBLIC_IP" ]; then
    echo "$PUBLIC_IP"
else
    echo "Unable to fetch public IP"
fi
echo ""
echo -e "${CYAN}Default Gateway :${NC}"
ip route | grep default
}

connectivity_status() {
echo -e "${GREEN}"
echo "*********CONNECTIVITY STATUS***********"
echo -e "${NC}"
if ping -c 1 google.com > /dev/null 2>&1
then 
    echo -e "${GREEN}Internet Status : Connected ${NC}"
else
    echo -e "${RED}Internet Status : Not Conected ${NC}"
fi
}

memory_info() {
echo ""
echo -e "${GREEN}"
echo "**************MEMORY USAGE**************"
echo -e "${NC}"
free -h
}

disk_info() {
echo ""
echo -e "${GREEN}*************DISK USAGE*************${NC}"
df -h
}
uptime_info() {
echo ""
echo -e "${GREEN}***********SYSTEM UPTIME************${NC}"
uptime
}
cpu_info() {

echo ""
echo -e "${GREEN}========== CPU INFORMATION ==========${NC}"

lscpu | grep -E "Model name|Architecture|CPU\(s\)|Thread|Core"

}
footer() {
echo ""
echo -e "${BLUE}==============================================${NC}"
echo -e "${GREEN}Network Information Retrieved Successfully!${NC}"
echo -e "${BLUE}==============================================${NC}"

}

# ==========================================
# Main Program
# ==========================================

print_header

system_info

network_info

connectivity_status

memory_info

disk_info

uptime_info

cpu_info

footer