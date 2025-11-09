# test create section
defmodule MyMenu.Orgs.Sections.SectionTest do
  use MyMenu.DataCase

  test "create section" do
    {:ok, org} = MyMenu.Orgs.Org.create_org(%{name: "Test Org"})

    assert {:ok, section} =
             MyMenu.Orgs.Sections.create_section(
               %{
                 title: "Test Section",
                 description: "Test Description",
                 image_url: "Test Image URL",
                 position: 0
               },
               %{tenant: "org_#{org.slug}"}
             )

    assert section.title == "Test Section"
    assert section.description == "Test Description"
    assert section.image_url == "Test Image URL"
    assert section.position == 0
  end

  # test if section is sorted by position
  test "test if section is sorted by position" do
    {:ok, org} = MyMenu.Orgs.Org.create_org(%{name: "Test Org"})
    tenant = "org_#{org.slug}"

    assert {:ok, _} =
             MyMenu.Orgs.Sections.create_section(
               %{
                 title: "Test Section 1",
                 description: "Test Description 1",
                 image_url: "Test Image URL 1",
                 position: 3
               },
               %{tenant: tenant}
             )

    assert {:ok, _} =
             MyMenu.Orgs.Sections.create_section(
               %{
                 title: "Test Section 2",
                 description: "Test Description 2",
                 image_url: "Test Image URL 2",
                 position: 2
               },
               %{tenant: tenant}
             )

    assert {:ok, _} =
             MyMenu.Orgs.Sections.create_section(
               %{
                 title: "Test Section 1",
                 description: "Test Description 1",
                 image_url: "Test Image URL 1",
                 position: 1
               },
               %{tenant: tenant}
             )

    assert {:ok, [section1, section2, section3]} =
             MyMenu.Orgs.Sections.read_sections(
               %{},
               %{tenant: tenant}
             )

    assert section1.position == 1
    assert section2.position == 2
    assert section3.position == 3
  end
end
