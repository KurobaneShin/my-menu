defmodule MyMenu.Orgs.Product do
  use Ash.Resource,
    domain: MyMenu.Orgs,
    data_layer: AshPostgres.DataLayer,
    # authorizers: [Ash.Policy.Authorizer],
    extensions: [AshAuthentication]

  postgres do
    table "products"
    repo MyMenu.Repo

    references do
      reference :section, index?: true, on_delete: :delete
    end
  end

  code_interface do
    define :create_product, action: :create
    define :read_products, action: :read
  end

  actions do
    defaults [:read]

    create :create do
      accept [:name, :price, :cover_image_url, :description, :images, :section_id]
    end
  end

  multitenancy do
    strategy :context
  end

  attributes do
    uuid_v7_primary_key :id

    attribute :name, :string, allow_nil?: false
    attribute :price, :money, allow_nil?: false
    attribute :cover_image_url, :string, allow_nil?: false
    attribute :description, :string, allow_nil?: false
    attribute :images, {:array, :string}, allow_nil?: false

    update_timestamp :updated_at
  end

  relationships do
    belongs_to :section, MyMenu.Orgs.Sections, allow_nil?: false, public?: true, sort: [:position]
  end
end
