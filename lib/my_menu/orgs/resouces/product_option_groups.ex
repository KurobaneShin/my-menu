defmodule MyMenu.Orgs.ProductOptionGroup do
  use Ash.Resource,
    domain: MyMenu.Orgs,
    data_layer: AshPostgres.DataLayer

  postgres do
    table "product_option_groups"
    repo MyMenu.Repo
  end

  code_interface do
    define :create_product_option_group, action: :create
  end

  actions do
    defaults [:read]

    create :create do
      accept [:name, :description, :min_select, :max_select, :order, :product_id]
    end
  end

  multitenancy do
    strategy :context
  end

  attributes do
    uuid_v7_primary_key :id

    attribute :name, :string, allow_nil?: false
    attribute :description, :string, allow_nil?: false
    attribute :min_select, :integer, allow_nil?: false, default: 0
    attribute :max_select, :integer, allow_nil?: false, default: 1
    attribute :order, :integer, allow_nil?: false, default: 0

    update_timestamp :updated_at
  end

  relationships do
    belongs_to :product, MyMenu.Orgs.Product, allow_nil?: false
    has_many :product_options, MyMenu.Orgs.ProductOption
  end

  identities do
    identity :unique_order, [:order]
  end
end
