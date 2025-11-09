defmodule MyMenu.Orgs.Products.ProductTest do
  use MyMenu.DataCase

  test "create product" do
    {:ok, org} = MyMenu.Orgs.Org.create_org(%{name: "Test Org"})

    tenant = "org_#{org.slug}"

    assert {:ok, section} =
             MyMenu.Orgs.Sections.create_section(
               %{
                 title: "Test Section",
                 description: "Test Description",
                 image_url: "Test Image URL",
                 position: 0
               },
               %{tenant: tenant}
             )

    assert {:ok, product} =
             MyMenu.Orgs.Product.create_product(
               %{
                 name: "Test Product",
                 price: %Money{amount: 100, currency: "BRL"},
                 cover_image_url: "Test Cover Image URL",
                 description: "Test Description",
                 section_id: section.id,
                 images: ["Test Image URL"]
               },
               %{tenant: tenant}
             )

    assert product.name == "Test Product"
    assert product.price == %Money{amount: Decimal.new("100"), currency: :BRL}
    assert product.cover_image_url == "Test Cover Image URL"
    assert product.description == "Test Description"
    assert product.images == ["Test Image URL"]
    assert product.section_id == section.id
  end
end
