#!/bin/bash

# application home
src="${BASH_SOURCE[0]}"

if [ -L "$src" ]; then
    path="$(readlink "$src")"
else
    path="$0"
fi

home=$(cd $(dirname $path) && pwd)

if [ ! -d $home/venv ];
then
  python3 -m venv $home/venv
fi

if [ -d $home/venv ];
then
    . $home/venv/bin/activate
fi


if [ -f $home/requirements.txt ];
then
  $home/venv/bin/pip install $home/requirements.txt
fi

ln -s $home/nsv2000t $home/../nsv2000t

chown -R zabbix:zabbix $home/../nsv2000t*
