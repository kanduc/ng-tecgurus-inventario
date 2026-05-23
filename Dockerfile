FROM node:18-alpine

# Crear usuario sin privilegios
RUN addgroup -S appgroup && adduser -S appuser -G appgroup

WORKDIR /app

# Copiar y instalar dependencias
COPY package.json yarn.lock ./
RUN yarn install --production

RUN mkdir -p /etc/todos && chown -R appuser:appuser /etc/todos

# Copiar código
COPY . .

# Asignar permisos y cambiar de usuario
RUN chown -R appuser:appgroup /app
USER appuser

# Exponer puerto y ejecutar
EXPOSE 3000
CMD ["node", "src/index.js"]
