defmodule MyMenu.Orgs.Sections do
  use Ash.Resource,
    domain: MyMenu.Orgs,
    data_layer: AshPostgres.DataLayer,
    authorizers: [Ash.Policy.Authorizer],
    extensions: [AshAuthentication]

  postgres do
    table "sections"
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

    attribute :title, :string, allow_nil?: false
    attribute :description, :string, allow_nil?: false
    attribute :image_url, :string, allow_nil?: false
    attribute :position, :integer, allow_nil?: false, default: 0

    update_timestamp :updated_at
  end

  relationships do
    has_many :products, MyMenu.Orgs.Product do
      destination_attribute :section_id
      public? true
    end
  end

  identities do
    identity :unique_position, [:position]
  end
end
