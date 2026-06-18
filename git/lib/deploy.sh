#!/bin/bash

run_deploy() {
    if [ "${DEPLOY_ENABLED:-false}" != "true" ]; then
        return 0
    fi

    case "${DEPLOY_TYPE:-none}" in
        none)
            echo "Deploy habilitado pero DEPLOY_TYPE=none, omitiendo despliegue."
            ;;
        docker)
            run_docker_deploy
            ;;
        docker-compose)
            run_docker_compose_deploy
            ;;
        ssh)
            run_ssh_deploy
            ;;
        kubernetes)
            run_kubernetes_deploy
            ;;
        *)
            echo "Error: DEPLOY_TYPE desconocido '${DEPLOY_TYPE:-}'" >&2
            exit 1
            ;;
    esac
}

run_docker_deploy() {
    if [ -z "${DOCKER_IMAGE:-}" ]; then
        echo "Error: DOCKER_IMAGE requerido para DEPLOY_TYPE=docker" >&2
        exit 1
    fi

    echo "Construyendo imagen Docker: $DOCKER_IMAGE"
    docker build -t "$DOCKER_IMAGE" .

    if [ -n "${DOCKER_CONTAINER:-}" ]; then
        echo "Reiniciando contenedor: $DOCKER_CONTAINER"
        docker rm -f "$DOCKER_CONTAINER" 2>/dev/null || true
        docker run -d --name "$DOCKER_CONTAINER" "$DOCKER_IMAGE"
    fi
}

run_docker_compose_deploy() {
    if [ ! -f "docker-compose.yml" ] && [ ! -f "docker-compose.yaml" ]; then
        echo "Error: docker-compose.yml no encontrado" >&2
        exit 1
    fi

    echo "Desplegando con docker compose..."
    docker compose up -d --build
}

run_ssh_deploy() {
    if [ -z "${DEPLOY_HOST:-}" ] || [ -z "${DEPLOY_PATH:-}" ]; then
        echo "Error: DEPLOY_HOST y DEPLOY_PATH requeridos para DEPLOY_TYPE=ssh" >&2
        exit 1
    fi

    echo "Desplegando vía SSH a ${DEPLOY_HOST}:${DEPLOY_PATH}..."
    rsync -avz --delete --exclude '.git' ./ "${DEPLOY_HOST}:${DEPLOY_PATH}/"
    ssh "$DEPLOY_HOST" "cd ${DEPLOY_PATH} && git pull 2>/dev/null || true"
}

run_kubernetes_deploy() {
    if [ ! -d "k8s" ] && [ ! -f "k8s.yaml" ] && [ ! -f "kubernetes.yaml" ]; then
        echo "Error: manifiestos Kubernetes no encontrados (k8s/, k8s.yaml o kubernetes.yaml)" >&2
        exit 1
    fi

    echo "Aplicando manifiestos Kubernetes..."
    if [ -d "k8s" ]; then
        kubectl apply -f k8s/
    elif [ -f "k8s.yaml" ]; then
        kubectl apply -f k8s.yaml
    else
        kubectl apply -f kubernetes.yaml
    fi
}
