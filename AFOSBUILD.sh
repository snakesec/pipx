
source /opt/AFOS/afos_shell_functions.sh

check_package_installed_apt "python3-venv"

if [ $? -eq 1 ]
then
  # Result is OK! Just continue...
  echo "python3-venv already installed... PASS!"
else
  # Install python3-venv using apt
  apt update
  apt install --no-install-recommends -y python3-venv
fi

VENV_PATH="/opt/ANDRAX/python3"

if [ ! -d "$VENV_PATH" ]; then
    echo "Virtual environment not found. Creating it at $VENV_PATH..."
    python3 -m venv "$VENV_PATH"
fi

source "$VENV_PATH/bin/activate"

/opt/ANDRAX/python3/bin/pip3 install pipx==1.21.2

if [ $? -eq 0 ]
then
  # Result is OK! Just continue...
  echo "Install PIPX... PASS!"
else
  # houston we have a problem
  exit 1
fi

cp -Rf andraxbin/* /opt/ANDRAX/bin

if [ $? -eq 0 ]
then
  # Result is OK! Just continue...
  echo "Copy andraxbin files... PASS!"
else
  # houston we have a problem
  exit 1
fi

