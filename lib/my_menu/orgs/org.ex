defmodule MyMenu.Orgs.Org do
  require Ash.Resource.Change.Builtins
  require Ash.Resource.Change.Builtins

  use Ash.Resource,
    domain: MyMenu.Orgs,
    data_layer: AshPostgres.DataLayer,
    # authorizers: [Ash.Policy.Authorizer],
    extensions: [AshAuthentication]

  postgres do
    table "orgs"
    repo MyMenu.Repo

    # Automatic tenant schema creation
    manage_tenant do
      template ["org_", :slug]
      create? true
      update? false
    end
  end

  actions do
    defaults [:read]

    create :create do
      accept [:name]

      change fn changeset, _context ->
        name = Ash.Changeset.get_attribute(changeset, :name)
        slug =
          name
          |> String.downcase()
          |> String.replace(" ", "-")

        Ash.Changeset.force_change_attribute(changeset, :slug, slug)
      end
    end

  end

  attributes do
    uuid_v7_primary_key :id

    attribute :name, :string do
      allow_nil? false
      public? true
    end

    attribute :slug, :string do
      allow_nil? false
      public? true
    end

    create_timestamp :created_at
    update_timestamp :updated_at
  end

  identities do
    identity :unique_slug, [:slug]
  end
end
