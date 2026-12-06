echo "This script will use sudo to set up your Linux distro. You will therefore be prompted for your password. You will most likely not need to enter it again."
sudo -v
sudo apt update
echo "Installing some essentials needed for other tools."
sudo apt install -y bind9-dnsutils tcpdump build-essentials wget apt-transport-https gpg git ca-certificates curl socat bubblewrap
