defmodule ToDoApi.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      ToDoApiWeb.Telemetry,
      ToDoApi.Repo,
      {DNSCluster, query: Application.get_env(:to_do_api, :dns_cluster_query) || :ignore},
      {Phoenix.PubSub, name: ToDoApi.PubSub},
      # Start a worker by calling: ToDoApi.Worker.start_link(arg)
      # {ToDoApi.Worker, arg},
      # Start to serve requests, typically the last entry
      ToDoApiWeb.Endpoint
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: ToDoApi.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    ToDoApiWeb.Endpoint.config_change(changed, removed)
    :ok
  end
end
