defmodule MyMenu.Repo do
  use Ecto.Repo,
    otp_app: :my_menu,
    adapter: Ecto.Adapters.Postgres
end
