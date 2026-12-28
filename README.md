# Meet Pin

Requires OneSync. Type `/meet 42` to send player 42 a snapshot of your current location. They can use `/meetaccept` within 30 seconds to replace their waypoint. The latest invitation wins. Locations come from the server and stay within the same routing bucket. Each sender can share once every ten seconds.

## Installation

Copy the folder as `resources/fivem-meetpin` and add `ensure fivem-meetpin` to `server.cfg`. Restart the server. No framework or database required.

## Testing

Run `lua test.lua` from this directory for mocked command checks. Verify the commands in FiveM before deploying.
