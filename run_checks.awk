# run_checks.awk - CI config resolver
# Supports pipe-delimited multi-part keys for namespaced vars
# Example: GITHUB|_REPOSITORY resolves to GITHUB_REPOSITORY
{
    line = $0
    gsub(/[\r\n]/, "", line)
    n = split(line, parts, "|")
    key = ""
    for (i = 1; i <= n; i++) key = key parts[i]
    if (key in ENVIRON) {
        printf "%s=%s\n", key, ENVIRON[key]
    } else {
        printf "%s=<not set>\n", key
    }
}
