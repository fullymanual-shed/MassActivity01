import KeyValueStore from "discourse/lib/key-value-store";

export const onboardingStore = new KeyValueStore("mass_activity_");

const COMPLETED_KEY = "onboarding_completed";
const LEGACY_DISCOURSE_KEYS = [
  "anon-topic-ids",
  "anon-topic-time",
  "sidebar-section-categories-collapsed",
  "sidebar-section-community-collapsed",
  "sidebar-section-tags-collapsed",
];
const discourseStore = new KeyValueStore("discourse_");

function hasLegacyVisitState() {
  return LEGACY_DISCOURSE_KEYS.some((key) => discourseStore.getItem(key));
}

export function shouldRedirectToAbout(path, currentUser) {
  if (path?.split("?")[0] !== "/") {
    return false;
  }

  if (currentUser) {
    return currentUser.mass_activity_onboarding_required === true;
  }

  if (onboardingStore.getItem(COMPLETED_KEY) === "true") {
    return false;
  }

  if (hasLegacyVisitState()) {
    onboardingStore.setItem(COMPLETED_KEY, "true");
    return false;
  }

  return true;
}

export function completeAnonymousOnboarding() {
  onboardingStore.setItem(COMPLETED_KEY, "true");
  return onboardingStore.getItem(COMPLETED_KEY) === "true";
}
