FROM node:24-alpine AS web
WORKDIR /app/frontend
RUN npm i -g pnpm@10.29.1
COPY frontend/ .
RUN pnpm install --frozen-lockfile && VITE_API_URL=/api pnpm build

FROM golang:1.25-bookworm AS api
WORKDIR /src
COPY backend/go.mod backend/go.sum ./
RUN go mod download
COPY backend/ .
RUN CGO_ENABLED=0 go build -trimpath -ldflags="-s -w" -o /out/app ./cmd/api
RUN CGO_ENABLED=0 GOBIN=/out go install github.com/pressly/goose/v3/cmd/goose@v3.24.3

FROM nginx:1.28-alpine
RUN apk add --no-cache ca-certificates
COPY --from=api /out/app /out/goose /usr/local/bin/
COPY backend/config.yaml /srv/config.yaml
COPY backend/migrations /srv/migrations
COPY --from=web /app/frontend/dist /usr/share/nginx/html
COPY conf/render/nginx.conf.template /srv/nginx.conf.template
COPY conf/render/start.sh /srv/start.sh
EXPOSE 10000
CMD ["sh", "/srv/start.sh"]
