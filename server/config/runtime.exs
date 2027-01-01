import Config
import Dotenvy

env_dir = Path.expand("../..", __DIR__)

source([
  Path.join(env_dir, "server.env.#{config_env()}"),
  Path.join(env_dir, "server.env"),
  System.get_env()
])

if env!("PHX_SERVER", :boolean, false) do
  config :hostwave_server, HostwaveServerWeb.Endpoint, server: true
end

config :hostwave_server, HostwaveServerWeb.Endpoint,
  http: [port: env!("PORT", :integer, 4000)]

if config_env() == :prod do
  config :hostwave_server, HostwaveServer.Repo,
    username: env!("POSTGRES_USER", :string!),
    password: env!("POSTGRES_PASSWORD", :string!),
    hostname: env!("POSTGRES_HOST", :string!),
    port: env!("POSTGRES_PORT", :integer, 5432),
    database: env!("POSTGRES_DB", :string!),
    pool_size: env!("POOL_SIZE", :integer, 10),
    socket_options: if(System.get_env("ECTO_IPV6") in ~w(true 1), do: [:inet6], else: [])

  secret_key_base =
    env!("SECRET_KEY_BASE", :string?, nil) ||
      raise """
      environment variable SECRET_KEY_BASE is missing.
      You can generate one by calling: mix phx.gen.secret
      """

  config :hostwave_server, HostwaveServerWeb.Endpoint,
    url: [host: env!("PHX_HOST", :string!), port: 443, scheme: "https"],
    http: [ip: {0, 0, 0, 0, 0, 0, 0, 0}],
    secret_key_base: secret_key_base

  config :hostwave_server, :dns_cluster_query, env!("DNS_CLUSTER_QUERY", :string?, nil)
else
  config :hostwave_server, HostwaveServer.Repo,
    username: env!("POSTGRES_USER", :string, "postgres"),
    password: env!("POSTGRES_PASSWORD", :string, "postgres"),
    hostname: env!("POSTGRES_HOST", :string, "localhost"),
    port: env!("POSTGRES_PORT", :integer, 5432),
    database: env!("POSTGRES_DB", :string, "hostwave_server_dev"),
    pool_size: env!("POOL_SIZE", :integer, 10)
end
