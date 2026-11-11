#!/usr/bin/env bash

echo "This document is the attached file for a clearsigned gpg signature." > clearsign.txt

echo "This will serve as proof of signature." >> clearsign.txt

echo "clearsign.txt is the original. clearsign.txt.asc is the signed copy." >> clearsign.txt

gpg --clearsign -u *@yahoo.com clearsign.txt

find . -type f -not -name "*.sh" -not -name "*.sh" -exec gpg -u *@yahoo.com --output detach.sig --detach-sig --armor {} +

find . -maxdepth 1 -type f ! -name "*.sig" ! -name "*.sh" -exec gpg --verify detach.sig {} +

gpg --output publickey.asc --export -a *@yahoo.com
