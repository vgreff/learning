 sudo $YUM install -y git



if [ -z `which apt`  ]
then
#------------------------------------------
	echo "Redhat"

sudo yum install -y net-tools wget gpg

sudo yum check-update -y
# sudo yum install -y code
# sudo yum install -y terminator

# sudo yum install -y python3
sudo yum install -y  cmake3 cmake-qt-gui 
# sudo yum install -y epel-release
# sudo dnf config-manager --set-enabled powertools
sudo yum install -y ninja-build
sudo yum groupinstall "Development Tools" -y
sudo yum install -y gdb
sudo yum install -y pv tcpreplay wireshark

sudo yum install -y wget gpg vim rename emacs


# paste this for AWS
sudo yum install -y socat jq  jc  dnf tree htop ipython3 gh
sudo dnf install -y 'dnf-command(config-manager)'
sudo dnf config-manager -y --add-repo https://cli.github.com/packages/rpm/gh-cli.repo
sudo dnf install -y gh

sudo yum install -y cmake-qt-gui 
sudo yum install -y meld
sudo yum install -y gitk
sudo yum install -y ddd

#to enable ssh access to machine
sudo yum install -y openssh-server
#sudo service ssh status
#sudo service ssh start
sudo systemctl enable sshd
sudo systemctl start sshd


sudo yum install -y sqlite sqlite-devel




else

#------------------------------------------
	echo "Ubuntu"


fi

# echo "install aws cli"
# cd /tmp
# curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" -o "awscliv2.zip"
# unzip awscliv2.zip
# sudo ./aws/install
# cd -

# echo "install rust"
# curl https://sh.rustup.rs -sSf | sh
