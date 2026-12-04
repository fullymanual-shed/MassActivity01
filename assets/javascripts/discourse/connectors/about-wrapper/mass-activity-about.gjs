import Component from "@glimmer/component";
import MassActivityAbout from "../../components/mass-activity-about";

export default class MassActivityAboutWrapper extends Component {
  <template>
    <div class="mass-activity-about-wrapper">
      <MassActivityAbout />
      <div class="mass-activity-about-wrapper__discourse-content">
        {{yield}}
      </div>
    </div>
  </template>
}
