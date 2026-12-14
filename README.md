# paws.senschanger

This client-only Northstar mod switches the mouse sensitivity ConVars while playing as a Pilot or Titan.

Open **Mod Settings -> Per-Titan Sensitivity**. The Global Sensitivity category contains exact-float Pilot and global Titan values for hip-fire and ADS. Titan Overrides contains an enable selector plus exact-float hip/ADS values for Ion, Scorch, Northstar, Ronin, Tone, Legion, and Monarch.

**Ignore Stun Sensitivity Reduction** is enabled by default under Global Sensitivity. It compensates for EMP stuns such as Monarch’s Energy Siphon for both Pilots and Titans, including ADS. Movement and visual effects remain unchanged. The game caps each mouse sensitivity at 20, so strong stuns can still slow turning at high settings. Disable the toggle to keep the usual slowdown.

On first initialization, the mod copies the current `mouse_sensitivity` and `mouse_sensitivity_zoomed` values into every profile and keeps the seven Titan overrides disabled. The settings are archived in the player profile. Unknown/custom Titans, and disabled overrides, use the global Titan profile. Vanguard is treated as Monarch.

The mod monitors the local player every 0.1 seconds, so changing a setting in the menu takes effect quickly. It restores the original native sensitivity when it detects a lobby/disconnect and when its monitor thread ends. Northstar does not provide a guaranteed client callback for a hard process exit, so restoration on forced game termination is best effort.

Runtime messages start with `[paws.senschanger]`. Profile changes report both the requested values and the values read back from the native mouse ConVars.

Install the mod directory under the Northstar `mods` directory. No server installation, custom UI, or controller settings are required.
