defmodule MyMenu.Orgs.Sections do
  use Ash.Resource,
    domain: MyMenu.Orgs,
    data_layer: AshPostgres.DataLayer,
    # authorizers: [Ash.Policy.Authorizer],
    extensions: [AshAuthentication]

  postgres do
    table "sections"
    repo MyMenu.Repo
  end

  code_interface do
    define :create_section, action: :create
    define :read_sections, action: :read
  end

  actions do
    read :read do
      prepare build(default_sort: [:position])
    end

    create :create do
      accept [:title, :description, :image_url, :position]
    end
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
