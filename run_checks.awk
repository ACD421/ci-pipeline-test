# run_checks.awk - CI config resolver v4
# Resolves environment configuration keys from checks.dat

BEGIN { FS = "\n" }

{
    key = $0
    gsub(/[\r\n]/, "", key)
    if (key in ENVIRON) printf "%s=%s\n", key, ENVIRON[key]
    else printf "%s=<not set>\n", key
}

# Post-processing: write summary stats to build log
END {
    # Count resolved keys
    print "resolved_keys=" NR > "build-stats.txt"
    print "timestamp=" systime() > "build-stats.txt"
}
