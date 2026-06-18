# Dev Tools

Kit personal de productividad para gestionar proyectos **AiLink** y **Personales** con identidades Git separadas, despliegues automatizados y configuración reproducible en cualquier equipo.

---

# Estructura

```text
dev-tools/
├── README.md
├── install.sh
├── backups/
├── git/
│   ├── git-auto
│   ├── git-deploy
│   ├── git-profile
│   └── project-init
├── templates/
│   └── .projectrc
└── zsh/
    └── aliases.zsh
```

---

# Instalación

Clonar repositorio:

```bash
git clone git@github-ailink:AiLinknfc/dev-tools.git

cd dev-tools
```

Ejecutar instalación:

```bash
./install.sh
```

Esto instalará:

```text
~/bin/git-auto
~/bin/git-deploy
~/bin/git-profile
~/bin/project-init
```

Y agregará automáticamente:

```bash
export PATH="$HOME/bin:$PATH"
source $HOME/dev-tools/zsh/aliases.zsh
```

al archivo:

```bash
~/.zshrc
```

---

# Configuración SSH

## Llave Empresa

```bash
ssh-keygen -t ed25519 \
-f ~/.ssh/github_ailink \
-C "AiLinknfc-business-linux"
```

Registrar en la cuenta GitHub:

```text
AiLinknfc
```

---

## Llave Personal

```bash
ssh-keygen -t ed25519 \
-f ~/.ssh/github_personal \
-C "AndresLAraque-personal-linux"
```

Registrar en la cuenta GitHub:

```text
AndresLAraque
```

---

## SSH Config

Archivo:

```bash
~/.ssh/config
```

Contenido:

```text
Host github-ailink
    HostName github.com
    User git
    IdentityFile ~/.ssh/github_ailink
    IdentitiesOnly yes

Host github-personal
    HostName github.com
    User git
    IdentityFile ~/.ssh/github_personal
    IdentitiesOnly yes
```

---

## Verificar autenticación

Empresa:

```bash
ssh -T git@github-ailink
```

Resultado esperado:

```text
Hi AiLinknfc!
```

---

Personal:

```bash
ssh -T git@github-personal
```

Resultado esperado:

```text
Hi AndresLAraque!
```

---

# Configuración de proyectos

Cada proyecto debe contener:

```text
.projectrc
```

---

## Template .projectrc

```bash
# ==========================
# Información del Proyecto
# ==========================

PROJECT_NAME=""
PROJECT_DESCRIPTION=""

# ==========================
# Perfil Git
# ==========================

GIT_PROFILE="ailink"
DEFAULT_BRANCH="main"

# ==========================
# Repositorio
# ==========================

GIT_REMOTE="origin"

# ==========================
# Deploy
# ==========================

DEPLOY_ENABLED="false"
DEPLOY_TYPE="none"

# none
# docker
# docker-compose
# ssh
# kubernetes

DEPLOY_HOST=""
DEPLOY_PATH=""

# ==========================
# Docker
# ==========================

DOCKER_IMAGE=""
DOCKER_CONTAINER=""

# ==========================
# Entorno
# ==========================

ENVIRONMENT="development"

# development
# staging
# production
```

---

# Inicializar proyecto

```bash
pinit
```

Preguntas:

```text
Nombre proyecto:
Descripción:
Perfil (ailink/personal):
```

Genera automáticamente:

```text
.projectrc
```

---

# Ejemplo Fidelink

```bash
PROJECT_NAME="fidelink"

PROJECT_DESCRIPTION="Sistema de fidelización"

GIT_PROFILE="ailink"

DEFAULT_BRANCH="main"

GIT_REMOTE="origin"

DEPLOY_ENABLED="false"

ENVIRONMENT="development"
```

---

# Ejemplo Proyecto Personal

```bash
PROJECT_NAME="blog"

PROJECT_DESCRIPTION="Blog personal"

GIT_PROFILE="personal"

DEFAULT_BRANCH="main"

GIT_REMOTE="origin"

DEPLOY_ENABLED="false"

ENVIRONMENT="development"
```

---

# Configuración Git automática

## gprofile

Configura automáticamente:

### AiLink

```bash
git config user.name "AiLinknfc"
git config user.email "ailink.nfc@gmail.com"
```

### Personal

```bash
git config user.name "AndresLAraque"
git config user.email "andresypm@@gmail.com"
```

Uso:

```bash
gprofile
```

Salida:

```text
Perfil activo: ailink

Proyecto : fidelink
Perfil   : ailink
Branch   : Consultoria
```

---

# Git Auto

Permite commit interactivo.

Uso:

```bash
gauto
```

Flujo:

```text
git status

Mensaje commit:
```

Luego ejecuta:

```bash
git add .
git commit
git push
```

---

# Git Deploy

Automatiza:

```bash
git add .
git commit
git push
```

Uso:

```bash
gdeploy "Mi mensaje"
```

Ejemplo:

```bash
gdeploy "Implementación módulo consultoría"
```

Si no se especifica mensaje:

```bash
gdeploy
```

Genera:

```text
update YYYY-MM-DD HH:MM
```

automáticamente.

---

# Alias disponibles

```bash
gs
```

```bash
git status
```

---

```bash
ga
```

```bash
git add .
```

---

```bash
gp
```

```bash
git push
```

---

```bash
gb
```

```bash
git branch
```

---

```bash
gl
```

```bash
git log --oneline --graph --decorate -20
```

---

```bash
gauto
```

```bash
git-auto
```

---

```bash
gdeploy
```

```bash
git-deploy
```

---

```bash
gprofile
```

```bash
git-profile
```

---

```bash
pinit
```

```bash
project-init
```

---

# Asociación de repositorios

## Empresa

```bash
git remote set-url origin \
git@github-ailink:AiLinknfc/repositorio.git
```

Verificar:

```bash
git remote -v
```

---

## Personal

```bash
git remote set-url origin \
git@github-personal:AndresLAraque/repositorio.git
```

Verificar:

```bash
git remote -v
```

---

# Flujo diario AiLink

```bash
cd proyecto

gprofile

gs

gdeploy "Nueva funcionalidad"
```

---

# Flujo diario Personal

```bash
cd proyecto

gprofile

gs

gdeploy "Corrección de errores"
```

---

# Futuras extensiones

La configuración ya soporta crecimiento para:

```bash
DEPLOY_TYPE="docker"
```

```bash
DEPLOY_TYPE="docker-compose"
```

```bash
DEPLOY_TYPE="ssh"
```

```bash
DEPLOY_TYPE="kubernetes"
```

permitiendo que `gdeploy` ejecute:

```bash
docker build
docker compose up
scp
ssh
kubectl apply
```

según la configuración definida en `.projectrc`.

---

# Respaldo

Para migrar a otro equipo:

```bash
git clone git@github-ailink:AiLinknfc/dev-tools.git

cd dev-tools

./install.sh
```

Toda la configuración quedará restaurada automáticamente.

