defmodule MyMenu.Orgs do
  use Ash.Domain, otp_app: :my_menu, extensions: [AshAdmin.Domain]

  admin do
    show? true
  end

  resources do
    resource MyMenu.Orgs.Org
    resource MyMenu.Orgs.Product
    resource MyMenu.Orgs.Sections
    resource MyMenu.Orgs.ProductOptionGroup
    resource MyMenu.Orgs.ProductOption
    resource MyMenu.Orgs.Client
  end
end
