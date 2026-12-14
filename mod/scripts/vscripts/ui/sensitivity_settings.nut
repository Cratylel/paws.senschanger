untyped

global function PawsSens_AddModSettings

const array<string> PAWS_SENS_TITANS = [ "ion", "scorch", "northstar", "ronin", "tone", "legion", "monarch" ]
const array<string> PAWS_SENS_TITAN_LABELS = [ "Ion", "Scorch", "Northstar", "Ronin", "Tone", "Legion", "Monarch" ]

void function PawsSens_Log( string message )
{
	printt( "[paws.senschanger] " + message )
}

void function PawsSens_InitializeProfiles()
{
	if ( GetConVarInt( "paws_sens_initialized" ) != 0 )
		return

	float hip = GetConVarFloat( "mouse_sensitivity" )
	float ads = GetConVarFloat( "mouse_sensitivity_zoomed" )
	SetConVarFloat( "paws_sens_original_hip", hip )
	SetConVarFloat( "paws_sens_original_ads", ads )
	SetConVarFloat( "paws_sens_pilot_hip", hip )
	SetConVarFloat( "paws_sens_pilot_ads", ads )
	SetConVarFloat( "paws_sens_titan_hip", hip )
	SetConVarFloat( "paws_sens_titan_ads", ads )

	foreach ( string titan in PAWS_SENS_TITANS )
	{
		SetConVarFloat( "paws_sens_" + titan + "_hip", hip )
		SetConVarFloat( "paws_sens_" + titan + "_ads", ads )
	}

	SetConVarInt( "paws_sens_initialized", 1 )
	PawsSens_Log( "seeded profiles from native sensitivity hip=" + hip + " ads=" + ads )
}

void function PawsSens_AddModSettings()
{
	PawsSens_Log( "registering Mod Settings" )
	PawsSens_InitializeProfiles()

	ModSettings_AddModTitle( "Per-Titan Sensitivity" )
	ModSettings_AddModCategory( "Global Sensitivity" )
	ModSettings_AddEnumSetting( "paws_sens_ignore_stun", "Ignore Stun Sensitivity Reduction", [ "Disabled", "Enabled" ] )
	ModSettings_AddSetting( "paws_sens_pilot_hip", "Pilot Sensitivity", "float" )
	ModSettings_AddSetting( "paws_sens_pilot_ads", "Pilot ADS Sensitivity", "float" )
	ModSettings_AddSetting( "paws_sens_titan_hip", "Global Titan Sensitivity", "float" )
	ModSettings_AddSetting( "paws_sens_titan_ads", "Global Titan ADS Sensitivity", "float" )

	ModSettings_AddModCategory( "Titan Overrides" )
	for ( int index = 0; index < PAWS_SENS_TITANS.len(); index++ )
	{
		string titan = PAWS_SENS_TITANS[ index ]
		string label = PAWS_SENS_TITAN_LABELS[ index ]
		ModSettings_AddEnumSetting( "paws_sens_" + titan + "_override", label + " Override", [ "Disabled", "Enabled" ] )
		ModSettings_AddSetting( "paws_sens_" + titan + "_hip", label + " Sensitivity", "float" )
		ModSettings_AddSetting( "paws_sens_" + titan + "_ads", label + " ADS Sensitivity", "float" )
	}
}
