
source /opt/ANDRAX/python3.13/bin/activate

/opt/ANDRAX/python3.13/bin/pip3 install pipx==1.8.0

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

