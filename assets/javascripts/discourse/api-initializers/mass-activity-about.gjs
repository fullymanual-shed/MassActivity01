import { service } from "@ember/service";
import { apiInitializer } from "discourse/lib/api";
import { i18n } from "discourse-i18n";
import { shouldRedirectToAbout } from "../lib/onboarding.js";

export default apiInitializer((api) => {
  api.addCommunitySectionLink((BaseSectionLink) => {
    return class MassActivityAboutSectionLink extends BaseSectionLink {
      @service site;

      get name() {
        return "mass-activity-about";
      }

      get route() {
        return "about";
      }

      get title() {
        return i18n("mass_activity.about.nav_label");
      }

      get text() {
        return i18n("mass_activity.about.nav_label");
      }

      get defaultPrefixValue() {
        return "circle-info";
      }

      get shouldDisplay() {
        const sections = this.currentUser
          ? this.currentUser.sidebarSections
          : this.site.anonymous_sidebar_sections;

        return !sections?.some((section) =>
          section.links?.some((link) => link.value === "/about")
        );
      }
    };
  });

  api.modifyClass(
    "route:discovery.index",
    (Superclass) =>
      class extends Superclass {
        beforeModel(transition) {
          if (
            shouldRedirectToAbout(
              transition?.intent?.url,
              this.currentUser
            )
          ) {
            return this.router.transitionTo("about");
          }

          return super.beforeModel(...arguments);
        }
      }
  );
});
