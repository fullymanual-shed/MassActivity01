# MassActivity01

Custom Discourse plugin for the MassActivity project.

## Locations

When Locations enables location controls for a topic, this plugin replaces the
address fields in the existing "Add a Location" window with one address search
field and a map. Search suggestions select an address and move the map marker;
clicking the map selects a point and looks up its address.

The selected city and search radius are shown under the Horizon "New topic"
button in the sidebar. Selecting the location opens the existing location
editor.

## About page

Provides a localized MassActivity introduction at `/about`, adds it to the
community sidebar, and directs first-time visitors from the homepage to the
introduction. Anonymous completion is saved in browser storage; authenticated
completion is saved to the user's account.

## Development

This repository contains the plugin code only.
Discourse core is maintained separately.
