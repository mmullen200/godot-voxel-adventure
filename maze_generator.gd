extends Node3D

const CELL_SIZE = 3.0  # Size of each grid cell (makes passages wide enough)
const WALL_HEIGHT = 2.0

var wall_mesh: BoxMesh
var wall_material: StandardMaterial3D
var wall_shape: BoxShape3D

func _ready():
	# Create reusable resources for walls
	wall_mesh = BoxMesh.new()
	wall_mesh.size = Vector3(CELL_SIZE, WALL_HEIGHT, CELL_SIZE)

	wall_material = StandardMaterial3D.new()
	wall_material.albedo_color = Color(0.5, 0.5, 0.5)  # Gray walls

	wall_shape = BoxShape3D.new()
	wall_shape.size = Vector3(CELL_SIZE, WALL_HEIGHT, CELL_SIZE)

	generate_maze()

func generate_maze():
	var file = FileAccess.open("res://maze_data.txt", FileAccess.READ)

	if file == null:
		push_error("Could not open maze_data.txt")
		return

	var row = 0
	var start_pos = Vector3.ZERO
	var end_pos = Vector3.ZERO

	while not file.eof_reached():
		var line = file.get_line()
		if line.is_empty():
			continue

		for col in range(line.length()):
			var char = line[col]
			var x = col * CELL_SIZE
			var z = row * CELL_SIZE

			if char == '#':
				# Create wall at this position
				create_wall(Vector3(x, WALL_HEIGHT / 2, z))
			elif char == 'S':
				# Store start position
				start_pos = Vector3(x, 2, z)
			elif char == 'E':
				# Store end position and create goal marker
				end_pos = Vector3(x, 1, z)
				create_goal(end_pos)

		row += 1

	file.close()

	# Move player to start position
	var player = get_node("/root/Main/Player")
	if player:
		player.position = start_pos

func create_wall(pos: Vector3):
	var wall = StaticBody3D.new()
	wall.position = pos

	var mesh_instance = MeshInstance3D.new()
	mesh_instance.mesh = wall_mesh
	mesh_instance.set_surface_override_material(0, wall_material)

	var collision = CollisionShape3D.new()
	collision.shape = wall_shape

	wall.add_child(mesh_instance)
	wall.add_child(collision)
	add_child(wall)

func create_goal(pos: Vector3):
	# Create a green goal marker
	var goal = MeshInstance3D.new()
	var goal_mesh = CylinderMesh.new()
	goal_mesh.top_radius = 0.5
	goal_mesh.bottom_radius = 0.5
	goal_mesh.height = 0.2

	var goal_material = StandardMaterial3D.new()
	goal_material.albedo_color = Color(0, 1, 0)  # Bright green
	goal_material.emission_enabled = true
	goal_material.emission = Color(0, 1, 0)
	goal_material.emission_energy = 0.5

	goal.mesh = goal_mesh
	goal.position = pos
	goal.set_surface_override_material(0, goal_material)
	add_child(goal)
