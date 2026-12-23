#!/bin/bash

exec uwsgi -s /run/linkr/linkr.sock --chmod-socket=660 --chown-socket jdtech:www-data --master --processes 4 --threads 2 --plugin python3 --venv .venv --module linkr.app:app
