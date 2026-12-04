# frozen_string_literal: true

RSpec.describe "MassActivity onboarding" do
  fab!(:user)

  it "saves completion for the signed-in user" do
    sign_in(user)

    post "/mass-activity/onboarding/complete.json"

    expect(response).to have_http_status(:ok)
    completion_field =
      UserCustomField.find_by(
        user_id: user.id,
        name: MassActivity::ONBOARDING_COMPLETED_FIELD
      )

    expect(completion_field&.value).to eq("t")
  end
end
