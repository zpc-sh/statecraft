defmodule Statecraft.Accounts do
  use Ash.Domain, otp_app: :statecraft, extensions: [AshAdmin.Domain]

  admin do
    show? true
  end

  resources do
    resource Statecraft.Accounts.Token
    resource Statecraft.Accounts.User
    resource Statecraft.Accounts.ApiKey
  end
end
