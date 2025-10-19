defmodule MyMenu.Ledger do
  use Ash.Domain,
    otp_app: :my_menu

  resources do
    resource MyMenu.Ledger.Account
    resource MyMenu.Ledger.Balance
    resource MyMenu.Ledger.Transfer
  end
end
