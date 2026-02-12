defmodule ToDoApi.Repo do
  use Ecto.Repo,
    otp_app: :to_do_api,
    adapter: Ecto.Adapters.Postgres
end
