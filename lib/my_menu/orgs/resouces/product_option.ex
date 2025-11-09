defmodule MyMenu.Orgs.ProductOption do
  use Ash.Resource,
    domain: MyMenu.Orgs,
    data_layer: AshPostgres.DataLayer

  postgres do
    table "product_options"
    repo MyMenu.Repo

    references do
      reference :product_option_group, index?: true, on_delete: :delete
    end
  end

  multitenancy do
    strategy :context
  end

  attributes do
    uuid_v7_primary_key :id

    attribute :name, :string, allow_nil?: false
    attribute :description, :string, allow_nil?: false
    attribute :price, :money, allow_nil?: false
    attribute :order, :integer, allow_nil?: false, default: 0

    update_timestamp :updated_at
  end

  relationships do
    belongs_to :product_option_group, MyMenu.Orgs.ProductOptionGroup, allow_nil?: false
  end
end
