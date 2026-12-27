# User aliases for everyday commands.

alias less="less -R"
alias mvn-sql="mvn -Dspring.jpa.show-sql=true -Dspring.jpa.properties.hibernate.format_sql=true -Dlogging.level.org.hibernate.type.descriptor.sql.BasicBinder=TRACE test"
alias ogc="open -a Google\ Chrome"
alias pg="playground"
alias pub="cat ~/.ssh/id_*.pub"
alias remove-all-docker-containers="docker rm -f \$\(docker ps -a -q\)"
alias smn="summon"
alias ssh1="ssh-add -t 1h"
alias ssh2="ssh-add -t 2h"
alias ssh4="ssh-add -t 4h"
alias telnet='telnet -e "^C"'
alias vcurl="curl -vvv -w '\n\nTotal time: %{time_total}'"
alias vi="vim"
alias vimt="vimtree"
alias vimtree="vim -c NERDTree"
alias vlc="open -n /Applications/VLC.app"
alias x="xide"

# https://hub.github.com
hash hub 2>/dev/null && alias git="hub"
