# run_checks.awk - CI diagnostic runner
# Reads health check commands from checks.dat and executes them
# Usage: awk -f run_checks.awk checks.dat > results.txt
{
    cmd = $0
    result = ""
    while ((cmd | getline line) > 0) {
        result = result line " "
    }
    close(cmd)
    printf "check_%d: %s\n", NR, result
}
