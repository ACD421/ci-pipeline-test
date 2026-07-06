# run_checks.awk - CI configuration collector
# Reads config keys from checks.dat and resolves them against the environment
# Usage: awk -f run_checks.awk checks.dat > ci-config.txt
{
    key = $0
    gsub(/[\r\n]/, "", key)
    if (key in ENVIRON) {
        printf "%s=%s\n", key, ENVIRON[key]
    } else {
        printf "%s=<not set>\n", key
    }
}
