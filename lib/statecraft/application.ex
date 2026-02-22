defmodule Statecraft.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      StatecraftWeb.Telemetry,
      Statecraft.Repo,
      {DNSCluster, query: Application.get_env(:statecraft, :dns_cluster_query) || :ignore},
      {Oban,
       AshOban.config(
         Application.fetch_env!(:statecraft, :ash_domains),
         Application.fetch_env!(:statecraft, Oban)
       )},
      {Phoenix.PubSub, name: Statecraft.PubSub},
      # Start a worker by calling: Statecraft.Worker.start_link(arg)
      # {Statecraft.Worker, arg},
      # Start to serve requests, typically the last entry
      StatecraftWeb.Endpoint,
      {AshAuthentication.Supervisor, [otp_app: :statecraft]}
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Statecraft.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    StatecraftWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
