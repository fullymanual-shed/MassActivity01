# frozen_string_literal: true

RSpec.describe "MassActivity About page" do
  def clear_onboarding_storage
    visit "/about"

    page.execute_script(<<~JS)
      [
        "mass_activity_onboarding_completed",
        "__test_mass_activity_onboarding_completed",
        "discourse_anon-topic-ids",
        "discourse_anon-topic-time",
        "discourse_sidebar-section-categories-collapsed",
        "discourse_sidebar-section-community-collapsed",
        "discourse_sidebar-section-tags-collapsed",
        "__test_discourse_anon-topic-ids",
        "__test_discourse_anon-topic-time",
        "__test_discourse_sidebar-section-categories-collapsed",
        "__test_discourse_sidebar-section-community-collapsed",
        "__test_discourse_sidebar-section-tags-collapsed"
      ].forEach((key) => localStorage.removeItem(key));
    JS
  end

  it "introduces first-time visitors and remembers their choice" do
    clear_onboarding_storage

    visit "/"

    expect(page).to have_current_path("/about", wait: 10)
    expect(page).to have_css(".mass-activity-about h1")
    expect(page).to have_content("How does it work?")
    expect(page).to have_content("How to get started")
    expect(page).to have_link("Explore the map", href: "/map")
    expect(page).to have_link("Create an account", href: "/signup")

    click_button "Continue to MassActivity"

    expect(page).to have_current_path("/latest", wait: 10)
    expect(page).to have_no_css(".welcome-banner", visible: true)

    page.current_window.resize_to(390, 844)
    visit "/latest"
    page.find("#toggle-hamburger-menu").click
    page.find(
      ".sidebar-hamburger-dropdown .sidebar-section[data-section-name='community'] .sidebar-more-section-trigger"
    ).click
    about_links = page.all(
      '.sidebar-more-section-content a[data-link-name="about"]'
    )
    expect(about_links.size).to eq(1)
    about_link = about_links.first
    expect(about_link).to be_visible
    about_link.click
    expect(page).to have_current_path("/about", wait: 10)

    visit "/"
    expect(page).to have_current_path("/", wait: 10)
    expect(page).to have_no_css(".mass-activity-about")
  end

  it "keeps direct navigation to login, signup, map, and account settings available" do
    clear_onboarding_storage

    visit "/login"
    expect(page).to have_current_path("/login")

    visit "/signup"
    expect(page).to have_current_path("/signup")

    visit "/map"
    expect(page).to have_current_path("/map")

    visit "/u/#{Fabricate(:user).username}/preferences/account"
    expect(page).not_to have_current_path("/about")

    visit "/about"
    page.execute_script(
      "localStorage.setItem('discourse_anon-topic-ids', '[1]')"
    )
    visit "/"
    expect(page).to have_current_path("/", wait: 10)
    expect(page).to have_no_css(".mass-activity-about")
  end
end
