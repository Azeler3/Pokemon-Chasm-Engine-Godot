class_name EncounterSystem

static func generate_species(species : StringName, level : int) -> Pokemon :
	return Pokemon.create(species, level)
