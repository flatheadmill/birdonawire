zmodload zsh/system

function :args:up {
    eval "$(args -d a,address -- "$@")"
}

function birdonawire_up {
}

function :execute:up {
    typeset lock
    mkdir -p /var/lib/birdonawire/etc
    touch /var/lib/birdonawire/etc/lock
    zsystem flock -f lock /var/lib/birdonawire/etc/lock
    {
        birdonawire_up
    } always {
        zsystem flock -u $lock
    }
}
