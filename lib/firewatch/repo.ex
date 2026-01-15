defmodule Firewatch.Repo do
  use Ecto.Repo,
    otp_app: :firewatch,
    adapter: Ecto.Adapters.Postgres
end
