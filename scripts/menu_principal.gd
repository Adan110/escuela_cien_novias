extends Control

const MENUS := ["MainMenu", "SubjectsMenu", "LessonMenu", "TeacherMenu"]
const BACKS := ["SubjectsMenu", "LessonMenu", "TeacherMenu"]
const LINKS := {
	"MainMenu/SubjectsButton": "SubjectsMenu",
	"SubjectsMenu/LessonButton": "LessonMenu",
	"SubjectsMenu/TeacherButton": "TeacherMenu",
}

var history: Array[String] = []
var current: String = "MainMenu"

func _ready() -> void:
	_connect_links()
	_connect_backs()
	_display("MainMenu")

func _connect_links() -> void:
	for path in LINKS:
		_connect_link(path)

func _connect_link(path: String) -> void:
	get_node(path).pressed.connect(go_to.bind(LINKS[path]))

func _connect_backs() -> void:
	for menu in BACKS:
		_connect_back(menu)

func _connect_back(menu: String) -> void:
	get_node(menu + "/BackButton").pressed.connect(go_back)

func go_to(screen: String) -> void:
	history.append(current)
	_display(screen)

func go_back() -> void:
	var target: String = history.pop_back() if not history.is_empty() else current
	_display(target)

func _hide_menu(menu: String) -> void:
	get_node(menu).hide()

func _display(screen: String) -> void:
	for menu in MENUS:
		_hide_menu(menu)
	get_node(screen).show()
	current = screen
