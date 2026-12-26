alias vim=nvim
alias cd=z

# Outputs the name of the current branch
function git_current_branch
    set ref (git symbolic-ref --quiet HEAD ^/dev/null)
    set ret $status
    if test $ret -ne 0
        if test $ret -eq 128
            return 1  # no git repo
        end
        set ref (git rev-parse --short HEAD ^/dev/null) ; or return
    end
    echo (string replace -r '^refs/heads/' '' $ref)
end

# git
abbr -a gs  'git status'
abbr -a ga  'git add'
abbr -a gcmsg 'git commit -m'
abbr -a gcl 'git clone'
abbr -a gco 'git checkout'
abbr -a gp  'git push'
abbr -a gl 'git pull'
abbr -a gd  'git diff'
abbr -a gds 'git diff --staged'
abbr -a gf  'git fetch'
abbr -a gco 'git checkout'
abbr -a gpsup 'git push --set-upstream origin (git_current_branch)'

