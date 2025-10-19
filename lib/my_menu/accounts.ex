defmodule MyMenu.Accounts do
  use Ash.Domain, otp_app: :my_menu, extensions: [AshAdmin.Domain]

  admin do
    show? true
  end

  resources do
    resource MyMenu.Accounts.Token
    resource MyMenu.Accounts.User
  end
end
