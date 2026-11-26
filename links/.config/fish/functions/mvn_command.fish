function mvn_command
    set -l cmd mvn
    for goal in (string split "" $argv)[4..]
        switch $goal
            case "c"
                set -a cmd clean
            case "d"
                set -a cmd deploy
            case "i"
                set -a cmd install
            case "p"
                set -a cmd package
            case "t"
                set -a cmd test
            case "v"
                set -a cmd verify
        end
    end
    echo $cmd
end
