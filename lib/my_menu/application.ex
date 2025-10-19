defmodule MyMenu.Application do
  # See https://hexdocs.pm/elixir/Application.html
  # for more information on OTP Applications
  @moduledoc false

  use Application

  @impl true
  def start(_type, _args) do
    children = [
      MyMenuWeb.Telemetry,
      MyMenu.Repo,
      {DNSCluster, query: Application.get_env(:my_menu, :dns_cluster_query) || :ignore},
      {Oban,
       AshOban.config(
         Application.fetch_env!(:my_menu, :ash_domains),
         Application.fetch_env!(:my_menu, Oban)
       )},
      {Phoenix.PubSub, name: MyMenu.PubSub},
      # Start a worker by calling: MyMenu.Worker.start_link(arg)
      # {MyMenu.Worker, arg},
      # Start to serve requests, typically the last entry
      MyMenuWeb.Endpoint,
      {Absinthe.Subscription, MyMenuWeb.Endpoint},
      AshGraphql.Subscription.Batcher,
      {AshAuthentication.Supervisor, [otp_app: :my_menu]}
    ]

    # See https://hexdocs.pm/elixir/Supervisor.html
    # for other strategies and supported options
    opts = [strategy: :one_for_one, name: MyMenu.Supervisor]
    Supervisor.start_link(children, opts)
  end

  # Tell Phoenix to update the endpoint configuration
  # whenever the application is updated.
  @impl true
  def config_change(changed, _new, removed) do
    MyMenuWeb.Endpoint.config_change(changed, removed)
    :ok
  end

  def all_tenants() do
    for org <- MyMenu.Orgs.all_organizations!() do
      org.schema
    end
  end
end
