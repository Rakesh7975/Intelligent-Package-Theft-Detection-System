#!/bin/sh
cd "$(dirname "$0")"
javac Server.java || exit 1
java Server
