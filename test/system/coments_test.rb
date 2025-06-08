require "application_system_test_case"

class ComentsTest < ApplicationSystemTestCase
  setup do
    @coment = coments(:one)
  end

  test "visiting the index" do
    visit coments_url
    assert_selector "h1", text: "Coments"
  end

  test "should create coment" do
    visit coments_url
    click_on "New coment"

    fill_in "Body", with: @coment.body
    fill_in "Name", with: @coment.name
    fill_in "Post", with: @coment.post_id
    click_on "Create Coment"

    assert_text "Coment was successfully created"
    click_on "Back"
  end

  test "should update Coment" do
    visit coment_url(@coment)
    click_on "Edit this coment", match: :first

    fill_in "Body", with: @coment.body
    fill_in "Name", with: @coment.name
    fill_in "Post", with: @coment.post_id
    click_on "Update Coment"

    assert_text "Coment was successfully updated"
    click_on "Back"
  end

  test "should destroy Coment" do
    visit coment_url(@coment)
    click_on "Destroy this coment", match: :first

    assert_text "Coment was successfully destroyed"
  end
end
