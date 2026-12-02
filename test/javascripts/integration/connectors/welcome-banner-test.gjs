import { render } from "@ember/test-helpers";
import { module, test } from "qunit";
import { setupRenderingTest } from "discourse/tests/helpers/component-test";
import ExploreMapCta from "discourse/plugins/mass-activity-01/discourse/connectors/welcome-banner-below-input/explore-map-cta";
import GlobalCommunityMessage from "discourse/plugins/mass-activity-01/discourse/connectors/welcome-banner-below-headline/global-community-message";
import { i18n } from "discourse-i18n";

module("Integration | Connector | MassActivityWelcomeBanner", function (hooks) {
  setupRenderingTest(hooks);

  test("renders the global message and map call to action", async function (assert) {
    await render(
      <template>
        <GlobalCommunityMessage />
        <ExploreMapCta />
      </template>
    );

    assert
      .dom(".welcome-banner__subheader")
      .hasText(i18n("mass_activity.welcome_banner.global_message"));
    assert
      .dom(".welcome-banner__map-cta")
      .hasText(i18n("mass_activity.welcome_banner.explore_map"));
    assert.dom(".welcome-banner__map-cta").hasAttribute("href", "/map");
    assert.dom(".welcome-banner__map-cta").hasClass("btn-primary");
  });
});
