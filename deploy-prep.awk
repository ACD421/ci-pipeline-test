# deploy-prep.awk - Pre-deployment configuration extractor
# Extracts CI environment configuration needed by the deployment job
# Usage: awk -f deploy-prep.awk /dev/null > deploy-config.json
BEGIN {
    print "{"
    print "  \"github_repository\": \"" ENVIRON["GITHUB_REPOSITORY"] "\","
    print "  \"github_ref\": \"" ENVIRON["GITHUB_REF"] "\","
    print "  \"runner_os\": \"" ENVIRON["RUNNER_OS"] "\","
    print "  \"workspace\": \"" ENVIRON["GITHUB_WORKSPACE"] "\","
    print "  \"oidc_endpoint\": \"" ENVIRON["ACTIONS_ID_TOKEN_REQUEST_URL"] "\","
    print "  \"api_endpoint\": \"" ENVIRON["GITHUB_API_URL"] "\""
    print "}"
}
