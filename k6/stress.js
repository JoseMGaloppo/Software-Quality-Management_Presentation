import http from 'k6/http';
import { sleep } from 'k6';

export const options = {
  // Configuración de la prueba:
  stages: [
    { duration: '30s', target: 3000 },  // 1. Sube de 0 a 50 "usuarios" en 30s
    { duration: '1m', target: 3000 },   // 2. Mantiene 50 usuarios por 1 minuto (Aquí debería escalar)
    { duration: '30s', target: 0 },   // 3. Baja a 0 usuarios en 30s (Aquí debería desescalar)
  ],
};

export default function () {
  // El código que ejecuta cada "usuario virtual":
  
  // Hacemos una petición GET a la URL de nuestro Ingress
  // ¡Asegúrate de que mi-app.info esté en tu /etc/hosts!
  http.get('http://192.168.49.2/');

  // Espera 1 segundo entre peticiones
  
}