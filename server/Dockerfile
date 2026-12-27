# ---------- Build ----------
FROM hexpm/elixir:1.20.5-erlang-29.1.2-alpine-3.24.3 AS builder

ENV MIX_ENV=prod
WORKDIR /app

RUN mix local.hex --force && mix local.rebar --force

COPY server/mix.exs server/mix.lock ./
RUN mix deps.get

COPY server/config ./config
COPY server/lib ./lib
COPY server/priv ./priv

RUN mix deps.compile && mix compile

RUN mix release

# ---------- Runtime ----------
FROM alpine:3.24.3

RUN apk add --no-cache openssl ncurses-libs libstdc++ && \
    addgroup -g 1000 app && adduser -u 1000 -G app -S app

WORKDIR /app
COPY --from=builder --chown=app:app /app/_build/prod/rel/ /app/

USER app

EXPOSE 4000

CMD ["/app/hostwave_server/bin/hostwave_server", "start"]
