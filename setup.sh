#!/bin/bash
cd "$(dirname "$0")" || exit 1

arch=$(uname -m)

codename=""
if [ -f /etc/os-release ]; then
    . /etc/os-release
    codename="${VERSION_CODENAME}"
fi

if [[ "${arch}" == "aarch64" && "${codename}" == "jammy" ]]; then
    ln -snf .env.jammy .env
    ln -snf .workspace.json.jammy .workspace.json
    ln -snf .buildtool.conf.jammy .buildtool.conf
elif [[ "${arch}" == "x86_64" ]]; then
    ln -snf .env.x86_64 .env
    ln -snf .workspace.json.x86_64 .workspace.json
    ln -snf .buildtool.conf.x86_64 .buildtool.conf
elif [[ "${arch}" == "aarch64" ]]; then
    ln -snf .env.aarch64 .env
    ln -snf .workspace.json.aarch64 .workspace.json
    ln -snf .buildtool.conf.aarch64 .buildtool.conf
else
    echo "unsupported arch: ${arch}, codename: ${codename}" >&2
    exit 1
fi
