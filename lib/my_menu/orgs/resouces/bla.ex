defmodule MyMenu.Orgs.Bla do
  use Ash.Resource,
    domain: MyMenu.Orgs,
    data_layer: AshPostgres.DataLayer,
    extensions: [AshAuthentication]

  postgres do
    table "bla"
    repo MyMenu.Repo
  end

  actions do
    defaults [:read]

    create :create do
      accept [:name]
    end
  end

  multitenancy do
    strategy :context
  end

  attributes do
    uuid_v7_primary_key :id

    attribute :name, :string do
      allow_nil? false
    end
  end

  identities do
    identity :unique_name, [:name], all_tenants?: true
  end
end
