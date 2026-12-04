import Component from "@glimmer/component";
import { tracked } from "@glimmer/tracking";
import { action } from "@ember/object";
import { service } from "@ember/service";
import { ajax } from "discourse/lib/ajax";
import { popupAjaxError } from "discourse/lib/ajax-error";
import DButton from "discourse/ui-kit/d-button";
import { i18n } from "discourse-i18n";
import { completeAnonymousOnboarding } from "../lib/onboarding.js";

export default class MassActivityAbout extends Component {
  @service currentUser;
  @service router;

  @tracked completing = false;

  @action
  async continueToMassActivity() {
    if (this.completing) {
      return;
    }

    this.completing = true;
    try {
      if (this.currentUser) {
        await ajax("/mass-activity/onboarding/complete.json", {
          type: "POST",
        });
        this.currentUser.set("mass_activity_onboarding_required", false);
      } else if (!completeAnonymousOnboarding()) {
        throw new Error(i18n("mass_activity.about.persistence_error"));
      }

      await this.router.transitionTo("discovery.latest");
    } catch (error) {
      popupAjaxError(error);
    } finally {
      this.completing = false;
    }
  }

  <template>
    <main class="mass-activity-about">
      <header class="mass-activity-about__hero">
        <p class="mass-activity-about__eyebrow">
          {{i18n "mass_activity.about.eyebrow"}}
        </p>
        <h1>{{i18n "mass_activity.about.title"}}</h1>
        <p class="mass-activity-about__intro">
          {{i18n "mass_activity.about.intro"}}
        </p>
        <DButton
          class="btn-primary mass-activity-about__continue"
          @action={{this.continueToMassActivity}}
          @disabled={{this.completing}}
          @icon="arrow-right"
          @label="mass_activity.about.continue"
        />
      </header>

      <section class="mass-activity-about__section">
        <h2>{{i18n "mass_activity.about.how_it_works_title"}}</h2>
        <ul class="mass-activity-about__steps">
          <li>{{i18n "mass_activity.about.discover_projects"}}</li>
          <li>{{i18n "mass_activity.about.explore_map"}}</li>
          <li>{{i18n "mass_activity.about.find_nearby"}}</li>
          <li>{{i18n "mass_activity.about.publish_project"}}</li>
          <li>{{i18n "mass_activity.about.connect_discussions"}}</li>
        </ul>
      </section>

      <section class="mass-activity-about__section">
        <h2>{{i18n "mass_activity.about.get_started_title"}}</h2>
        <ol class="mass-activity-about__steps">
          <li>{{i18n "mass_activity.about.step_latest"}}</li>
          <li>{{i18n "mass_activity.about.step_map"}}</li>
          <li>{{i18n "mass_activity.about.step_account"}}</li>
          <li>{{i18n "mass_activity.about.step_profile"}}</li>
          <li>{{i18n "mass_activity.about.step_publish"}}</li>
        </ol>
      </section>

      <nav
        aria-label={{i18n "mass_activity.about.navigation_label"}}
        class="mass-activity-about__links"
      >
        <a class="btn btn-default" href="/latest">
          {{i18n "mass_activity.about.latest_link"}}
        </a>
        <a class="btn btn-default" href="/map">
          {{i18n "mass_activity.about.map_link"}}
        </a>
        <a class="btn btn-default" href="/signup">
          {{i18n "mass_activity.about.signup_link"}}
        </a>
        <a class="btn btn-default" href="/new-topic">
          {{i18n "mass_activity.about.create_link"}}
        </a>
      </nav>
    </main>
  </template>
}
