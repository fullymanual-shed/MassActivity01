# frozen_string_literal: true

# name: mass-activity-01
# about: Custom functionality for the MassActivity project
# version: 0.1.0
# authors: MassActivity

register_asset "stylesheets/common/location-map-picker.scss"
register_asset "stylesheets/common/mass-activity-about.scss"

module ::MassActivity
  PLUGIN_NAME = "mass-activity-01"
  ONBOARDING_COMPLETED_FIELD = "mass_activity_onboarding_completed"
  ONBOARDING_LAUNCH_DATE = Date.new(2026, 12, 3)
end

Discourse::Application.routes.append do
  post "/mass-activity/onboarding/complete" =>
         "mass_activity/onboarding#complete"
end

after_initialize do
  require_relative "app/controllers/mass_activity/onboarding_controller"

  register_user_custom_field_type(
    MassActivity::ONBOARDING_COMPLETED_FIELD,
    :boolean
  )

  add_to_serializer(:current_user, :mass_activity_onboarding_required) do
    object.created_at.to_date >= MassActivity::ONBOARDING_LAUNCH_DATE &&
      !ActiveModel::Type::Boolean.new.cast(
        object.custom_fields[MassActivity::ONBOARDING_COMPLETED_FIELD]
      )
  end
end
