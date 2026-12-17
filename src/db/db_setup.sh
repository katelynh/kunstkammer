#!/usr/bin/env bash 
# NOTE: DO NOT RUN THIS SCRIPT MORE THAN ONCE. 
# this is run ONCE to setup the postgresql19 server 
# and initialize the database ...
# no idea how it will break 

{ sudo dnf install -y https://download.postgresql.org/pub/repos/yum/reporpms/EL-9-x86_64/pgdg-redhat-repo-latest.noarch.rpm && echo "installed repository RPM" ; } || { echo "ERROR: failed to install repository RPM" ; exit 1 ; }

{ sudo dnf install -y postgresql19-server && echo "installed postgresql19 server" ; } || { echo "ERROR: failed to install postgresql19 server" ; exit 1 ; }

echo "Initializing database... (automatic start enabled)"
sudo /usr/pgsql-19/bin/postgresql-19-setup initdb
sudo systemctl enable postgresql-19
sudo systemctl start postgresql-19
