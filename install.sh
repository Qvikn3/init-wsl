echo "This script will use sudo to set up your Linux distro. You will therefore be prompted for your password. You will most likely not need to enter it again."
sudo -v
sudo apt update

echo "Installing some essentials needed for other tools."
sudo apt install -y bind9-dnsutils tcpdump build-essential wget apt-transport-https gpg git ca-certificates curl socat bubblewrap util-linux-extra zip unzip

echo "Creating some directories."
mkdir -p ~/workspace
mkdir -p ~/.m2
mkdir -p ~/.claude

echo "Installing Java/JDKs."
wget -qO - https://packages.adoptium.net/artifactory/api/gpg/key/public | gpg --dearmor | sudo tee /etc/apt/trusted.gpg.d/adoptium.gpg > /dev/null
echo "deb https://packages.adoptium.net/artifactory/deb $(awk -F= '/^VERSION_CODENAME/{print$2}' /etc/os-release) main" | sudo tee /etc/apt/sources.list.d/adoptium.list
sudo apt update
sudo apt install -y temurin-17-jdk temurin-21-jdk temurin-25-jdk java-common
sudo update-java-alternatives -s temurin-25-jdk-amd64

echo "Installing Docker"
sudo apt remove $(dpkg --get-selections docker.io docker-compose docker-compose-v2 docker-doc docker-buildx podman-docker containerd runc | cut -f1)
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/ubuntu/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc
sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/ubuntu
Suites: $(. /etc/os-release && echo "${UBUNTU_CODENAME:-$VERSION_CODENAME}")
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOF
sudo apt update
sudo apt install -y util-linux-extra docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
sudo usermod -aG docker $USER
newgrp docker

echo "Installing Claude Code."
curl -fsSL https://claude.ai/install.sh | bash
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc && source ~/.bashrc

cat << EOF
Installation successfully completed.
Here are some things you'll likely need to do next:
1. Set up git config by running
git config --global user.name "Your Name Here"
git config --global user.email "Your Email Here"
2. Set up ssh keys by running
ssh-keygen -t ed25519 -C "Your Email Here"
You will then need to add the public key to GitHub. Remember to authorize the key if needed.
EOF
