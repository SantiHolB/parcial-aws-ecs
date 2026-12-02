# Imagen base desde ECR Public (evita el límite de pulls de Docker Hub en CodeBuild)
FROM public.ecr.aws/docker/library/nginx:alpine

RUN apk add --no-cache curl jq

COPY index.html /usr/share/nginx/html/index.html
COPY ecs-info.sh /docker-entrypoint.d/40-ecs-info.sh
RUN sed -i 's/\r$//' /docker-entrypoint.d/40-ecs-info.sh && chmod +x /docker-entrypoint.d/40-ecs-info.sh

EXPOSE 80
