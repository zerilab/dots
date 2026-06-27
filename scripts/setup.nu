{{- if eq .chezmoi.os "Android" }}
 apt update -y 
 aot upgrade -y
 apt install -y ripgrep fzf
{{- else if eq .chezmoi.os "darwin" }}
brew install ripgrep fzf
{{- end }}  
