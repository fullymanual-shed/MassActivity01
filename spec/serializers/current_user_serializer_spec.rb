# frozen_string_literal: true

RSpec.describe CurrentUserSerializer do
  fab!(:new_user) do
    Fabricate(
      :user,
      created_at: MassActivity::ONBOARDING_LAUNCH_DATE.to_time
    )
  end
  fab!(:existing_user) do
    Fabricate(
      :user,
      created_at: (MassActivity::ONBOARDING_LAUNCH_DATE - 1.day).to_time
    )
  end

  def serialized_user(user)
    described_class.new(user, scope: user.guardian, root: false).as_json
  end

  it "requires onboarding for accounts created on or after the launch date" do
    expect(serialized_user(new_user)[:mass_activity_onboarding_required]).to eq(
      true
    )
  end

  it "does not require onboarding for accounts created before the launch date" do
    expect(
      serialized_user(existing_user)[:mass_activity_onboarding_required]
    ).to eq(false)
  end

  it "stops requiring onboarding after completion" do
    new_user.custom_fields[MassActivity::ONBOARDING_COMPLETED_FIELD] = "true"
    new_user.save_custom_fields

    expect(serialized_user(new_user)[:mass_activity_onboarding_required]).to eq(
      false
    )
  end
end
