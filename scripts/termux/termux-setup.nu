#!/usr/bin/env nu
echo "setup termux on android "
cd ~
echo $env.pwd
{{ if -eq .chezmoi.os "android" }}
      rm ../usr/etc/motd
      echo removeded termux banner
{{ end }}

