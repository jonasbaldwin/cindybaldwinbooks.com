FROM ghcr.io/gohugoio/hugo:v0.161.1 AS build

WORKDIR /src
COPY . .
RUN hugo --minify --gc

FROM caddy:2.10.2-alpine

COPY Caddyfile /etc/caddy/Caddyfile
COPY --from=build /src/public /srv

ENV PORT=8080
EXPOSE 8080

CMD ["caddy", "run", "--config", "/etc/caddy/Caddyfile", "--adapter", "caddyfile"]
