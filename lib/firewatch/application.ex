defmodule Firewatch.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      FirewatchWeb.Telemetry,
      Firewatch.Repo,
      {DNSCluster, query: Application.get_env(:firewatch, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: Firewatch.PubSub},
      # Start the Finch HTTP client for sending emails
      {Finch, name: Firewatch.Finch},
      # Start a worker by calling: Firewatch.Worker.start_link(arg)
      # {Firewatch.Worker, arg},
      # Start to serve requests, typically the last entry
      FirewatchWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: Firewatch.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    FirewatchWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
