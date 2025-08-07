defmodule Learnphoenix.Repo do
  use Ecto.Repo,
    otp_app: :learnphoenix,
    adapter: Ecto.Adapters.Postgres
end
