# frozen_string_literal: true

require 'rails_helper'

RSpec.describe "Flash Notifications", type: :system, js: true do
  # Determine a common setup. For this example, let's assume we have a
  # Posts form, but you can adapt this to any resource you have.

  it "displays a success flash message after a standard redirect" do
    visit new_user_session_path

    # Trigger a flash (e.g., Log in successfully)
    fill_in "Email", with: "user@example.com"
    fill_in "Password", with: "password"
    click_button "Log in"

    # 1. Assert Presence
    # We look for the text and the specific Tailwind class for 'success' (green border)
    expect(page).to have_content("Signed in successfully")
    expect(page).to have_css(".border-green-500") # Ensures correct styling logic

    # 2. Assert Animation Entry
    # The Stimulus controller removes 'opacity-0' and adds 'translate-y-0'
    expect(page).to have_css(".translate-y-0")
  end

  it "displays a flash message via Turbo Stream without reloading" do
    visit posts_path

    # Trigger a Turbo action (e.g., creating a post via a modal or inline form)
    fill_in "New Post", with: "Hello Turbo World"
    click_button "Create Post"

    # Expect page NOT to reload (you can check this by ensuring scroll position or specific JS state,
    # but Capybara handles 'have_content' dynamically)

    # 1. Assert the flash appears dynamically
    within("#flash-notifications") do
      expect(page).to have_content("Post created successfully!")
      expect(page).to have_css(".border-green-500")
    end
  end

  it "can be dismissed manually by clicking the close button" do
    visit root_path

    # Trigger a flash manually via script execution or a test helper route
    # Or just perform an action we know triggers one
    page.execute_script("document.cookie = 'flash_test=true'")
    visit new_user_session_path # Assume this triggers a generic flash for the test context

    # Wait for flash to appear
    expect(page).to have_content("You need to sign in")

    # Click the close button
    # We scope it to the flash container to be safe
    within("#flash-notifications") do
      find("button").click
    end

    # Assert it disappears
    # We check that the element is removed from the DOM
    expect(page).to have_no_content("You need to sign in")
  end

  it "automatically dismisses itself after the delay" do
    visit root_path
    # Trigger flash...

    expect(page).to have_content("Welcome back")

    # Wait for the delay (2 seconds as configured for test env)
    # verify it is gone.
    # Note: 'have_no_content' will wait up to Capybara.default_max_wait_time
    # so as long as the removal happens before the timeout, this passes.
    expect(page).to have_no_content("Welcome back", wait: 3)
  end
end