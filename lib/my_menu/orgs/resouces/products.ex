defmodule MyMenu.Orgs.Product do
  use Ash.Resource,
    domain: MyMenu.Orgs,
    data_layer: AshPostgres.DataLayer,
    authorizers: [Ash.Policy.Authorizer],
    extensions: [AshAuthentication]

  postgres do
    table "products"
    repo MyMenu.Repo
  end

  actions do
    defaults [:read]
  end

  multitenancy do
    strategy :context
  end

  attributes do
    uuid_v7_primary_key :id

    attribute :name, :string do
      allow_nil? false
    end

    attribute :price, :money do
      allow_nil? false
    end

    attribute :cover_image_url, :string do
      allow_nil? false
    end

    attribute :description, :string do
      allow_nil? false
    end

    attribute :images, {:array, :string} do
      allow_nil? false
    end

    update_timestamp :updated_at
  end

  relationships do
    belongs_to :section, MyMenu.Orgs.Sections, allow_nil?: false, public?: true
  end
end
