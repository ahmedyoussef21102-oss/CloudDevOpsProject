def buildScanPush(Map cfg) {
    def image = "${cfg.registry}/${cfg.project}/${cfg.service}:${cfg.tag}"

    sh """
        set -eu
        docker build -t '${image}' '${cfg.context}'
        trivy image --exit-code 1 --severity HIGH,CRITICAL '${image}'
        docker push '${image}'
        docker image rm '${image}'
    """
}

def updateManifest(Map cfg) {
    def files = [
        'auth-service': 'Kubernetes/deployments/auth-deployment.yaml',
        'roadmap-service': 'Kubernetes/deployments/roadmap-deployment.yaml',
        'frontend': 'Kubernetes/deployments/frontend-deployment.yaml'
    ]

    def file = files[cfg.service]
    if (!file) {
        error("Unknown service: ${cfg.service}")
    }

    def image = "${cfg.registry}/${cfg.project}/${cfg.service}:${cfg.tag}"

    sh """
        set -eu
        sed -i 's|^[[:space:]]*image: .*|          image: ${image}|' '${file}'
    """
}

def cleanup(Map cfg) {
    ['auth-service', 'roadmap-service', 'frontend'].each { service ->
        def image = "${cfg.registry}/${cfg.project}/${service}:${cfg.tag}"
        sh "docker image rm '${image}' 2>/dev/null || true"
    }
}
