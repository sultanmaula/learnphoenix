defmodule Learnphoenix.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      LearnphoenixWeb.Telemetry,
      Learnphoenix.Repo,
      {DNSCluster, query: Application.get_env(:learnphoenix, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Learnphoenix.PubSub},
      # Start a worker by calling: Learnphoenix.Worker.start_link(arg)
      # {Learnphoenix.Worker, arg},
      # Start to serve requests, typically the last entry
      LearnphoenixWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Learnphoenix.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    LearnphoenixWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
