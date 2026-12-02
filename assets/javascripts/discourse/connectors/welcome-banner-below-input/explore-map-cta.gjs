import getURL from "discourse/lib/get-url";
import DButton from "discourse/ui-kit/d-button";
import { i18n } from "discourse-i18n";

export default <template>
  <DButton
    class="btn-primary welcome-banner__map-cta"
    @href={{getURL "/map"}}
    @icon="map"
    @translatedLabel={{i18n "mass_activity.welcome_banner.explore_map"}}
  />
</template>;
