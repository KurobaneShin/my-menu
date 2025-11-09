# test create org
defmodule MyMenu.Orgs.OrgTest do
  use MyMenu.DataCase

  test "create org" do
    assert {:ok, org} = MyMenu.Orgs.Org.create_org(%{name: "Test Org"})
    assert org.name == "Test Org"
    assert org.slug == "test-org"
  end
end
