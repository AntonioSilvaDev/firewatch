defmodule Firewatch.Repo.Migrations.AddTimescaleDBExtension do
  use Ecto.Migration

  def change do
    execute "CREATE EXTENSION IF NOT EXISTS timescaledb"
  end
end
