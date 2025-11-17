VERDE='\033[0;32m'
ROJO='\033[0;31m'
AMARILLO='\033[1;33m'
SIN_COLOR='\033[0m'

echo -e "${AMARILLO}----- INICIANDO MINIKUBE (DRIVER = DOCKER) -----${SIN_COLOR}"
minikube start --driver=docker

echo -e "${AMARILLO}----- HABILITANDO ADDONS -----${SIN_COLOR}"
minikube addons enable ingress
minikube addons enable metrics-server

echo -e "${AMARILLO}----- ESTADO ACTUAL -----${SIN_COLOR}"
minikube status

echo -e "${AMARILLO}----- GESTIÓN DE IMAGEN DOCKER -----${SIN_COLOR}"

read -p "¿Deseas construir la imagen 'mi-app-image:latest' ahora? (S/n): " -n 1 -r
echo 


if [[ $REPLY =~ ^[Ss]$ || $REPLY == "" ]]; then
    echo -e "\n${AMARILLO}Construyendo imagen Docker...${SIN_COLOR}"
    cd ../app
    if docker build -t mi-app-image:latest .; then
        echo -e "${VERDE}✔ Imagen construida correctamente.${SIN_COLOR}"
    else
        echo -e "${ROJO}✘ Error al construir la imagen. Revisa tu Dockerfile.${SIN_COLOR}"
        exit 1 # Salimos del script si falla el build
    fi
else
    echo -e "\nSaltando paso de construcción..."
fi

echo -e "${AMARILLO}----- CARGANDO IMAGEN EN MINIKUBE -----${SIN_COLOR}"
echo "Cargando 'mi-app-image:latest'..."

# Intentamos cargar la imagen
minikube image load mi-app-image:latest

# Chequeamos el código de salida del comando anterior ($?)
if [ $? -eq 0 ]; then
  echo -e "${VERDE}✔ Imagen cargada correctamente en Minikube.${SIN_COLOR}"
else
  echo -e "${ROJO}✘ Error al cargar la imagen.${SIN_COLOR}"
  exit 1
fi

echo -e "${AMARILLO}----- IMÁGENES DISPONIBLES EN MINIKUBE -----${SIN_COLOR}"
minikube image ls 

echo -e "${VERDE}----- FIN DEL SCRIPT -----${SIN_COLOR}"