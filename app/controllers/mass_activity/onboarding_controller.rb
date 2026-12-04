# frozen_string_literal: true

module MassActivity
  class OnboardingController < ::ApplicationController
    requires_plugin PLUGIN_NAME
    before_action :ensure_logged_in

    def complete
      current_user.upsert_custom_fields(ONBOARDING_COMPLETED_FIELD => true)

      render json: success_json
    end
  end
end
