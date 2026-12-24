if test "$GPG_TTY" = 'not a tty'
    set -e GPG_TTY
end

if isatty stdin
    set -gx GPG_TTY (tty)
    gpg-connect-agent updatestartuptty /bye > /dev/null
end
