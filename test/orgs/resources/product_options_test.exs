defmodule MyMenu.Orgs.Products.ProductOptionsTest do
  use MyMenu.DataCase

  test "create product option group" do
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

    assert {:ok, product_option_group} =
             MyMenu.Orgs.ProductOptionGroup.create_product_option_group(
               %{
                 name: "Test Product Option Group",
                 description: "Test Description",
                 product_id: product.id
               },
               %{tenant: tenant}
             )

    assert {:ok, product_option_group2} =
             MyMenu.Orgs.ProductOptionGroup.create_product_option_group(
               %{
                 name: "Test Product Option Group 2",
                 description: "Test Description 2",
                 product_id: product.id,
                 order: 1
               },
               %{tenant: tenant}
             )

    assert product_option_group.name == "Test Product Option Group"
    assert product_option_group.description == "Test Description"
    assert product_option_group.product_id == product.id
    assert product_option_group2.order == 1
    assert product_option_group2.product_id == product.id
    assert product_option_group2.name == "Test Product Option Group 2"
    assert product_option_group2.description == "Test Description 2"
  end
end
