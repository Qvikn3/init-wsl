echo "This script will use sudo to set up your Linux distro. You will therefore be prompted for your password. You will most likely not need to enter it again."
sudo -v
sudo apt update
echo "Installing some essentials needed for other tools."
sudo apt install -y bind9-dnsutils tcpdump build-essential wget apt-transport-https gpg git ca-certificates curl socat bubblewrap
echo "Installing Java/JDKs."
wget -qO - https://packages.adoptium.net/artifactory/api/gpg/key/public | gpg --dearmor | sudo tee /etc/apt/trusted.gpg.d/adoptium.gpg > /dev/null
echo "deb https://packages.adoptium.net/artifactory/deb $(awk -F= '/^VERSION_CODENAME/{print$2}' /etc/os-release) main" | sudo tee /etc/apt/sources.list.d/adoptium.list
sudo apt update
sudo apt install -y temurin-21-jdk temurin-25-jdk java-common
sudo update-java-alternatives -s temurin-25-jdk-amd64
echo "Creating some directories."
mkdir -p ~/workspace
mkdir -p ~/.m2
echo "Installing Claude Code."
curl -fsSL https://claude.ai/install.sh | bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc && source ~/.bashrc
echo "Installing Docker"
