# ---------- Build ----------
FROM node:24-alpine AS build

WORKDIR /src

COPY package.json package-lock.json ./
COPY nx.json tsconfig.base.json eslint.config.mjs ./
COPY apps/web/project.json apps/web/eslint.config.mjs* apps/web/

RUN npm ci --frozen-lockfile

COPY apps/web/ apps/web/

RUN npx nx build web --configuration production

# ---------- Runtime ----------
FROM nginx:alpine

COPY --from=build /src/dist/apps/web/browser /usr/share/nginx/html

RUN printf 'server {\n\
    listen 80;\n\
    server_name localhost;\n\
    root /usr/share/nginx/html;\n\
    index index.html;\n\
\n\
    location / {\n\
        try_files $uri $uri/ /index.html;\n\
    }\n\
\n\
    location ~* \\.(js|css|woff2?|png|jpg|jpeg|svg|ico)$ {\n\
        expires 1y;\n\
        add_header Cache-Control "public, immutable";\n\
        try_files $uri =404;\n\
    }\n\
}\n' > /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]
