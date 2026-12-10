extends Control

var current_scene := 0
var scenes := [
    {"title":"The pickup window","customer":"Maya · customer","line":"I was told this order would be ready by noon. I have to leave in twenty minutes.","clue":"The promised time has passed; her next commitment is soon.","question":"What do you verify before offering a solution?"},
    {"title":"A price that does not match","customer":"Devon · customer","line":"The shelf tag says one price, but the register shows another.","clue":"The mismatch needs checking under store policy.","question":"How can you investigate without promising an outcome?"},
    {"title":"The gift with a constraint","customer":"Rina · customer","line":"I need a gift for my brother. He is sensitive to strong scents.","clue":"The customer has given a specific product constraint.","question":"What question would narrow the options respectfully?"}
]
var title_label: Label
var customer_label: Label
var dialogue_label: Label
var clue_label: Label
var question_label: Label
var response_label: Label
var scene_bg: TextureRect

func _ready() -> void:
    scene_bg = TextureRect.new()
    scene_bg.color = Color(0.10, 0.20, 0.15, 1.0)
    scene_bg.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(scene_bg)
    var shade := ColorRect.new()
    shade.color = Color(0.025, 0.08, 0.055, 0.82)
    shade.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
    add_child(shade)
    var panel := VBoxContainer.new()
    panel.set_anchors_and_offsets_preset(Control.PRESET_CENTER)
    panel.position = Vector2(-470, -260)
    panel.size = Vector2(940, 520)
    panel.add_theme_constant_override("separation", 18)
    add_child(panel)
    title_label = Label.new()
    title_label.add_theme_font_size_override("font_size", 38)
    panel.add_child(title_label)
    customer_label = Label.new()
    customer_label.add_theme_font_size_override("font_size", 20)
    panel.add_child(customer_label)
    dialogue_label = Label.new()
    dialogue_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    dialogue_label.add_theme_font_size_override("font_size", 25)
    panel.add_child(dialogue_label)
    clue_label = Label.new()
    clue_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    clue_label.add_theme_font_size_override("font_size", 19)
    panel.add_child(clue_label)
    question_label = Label.new()
    question_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    question_label.add_theme_font_size_override("font_size", 22)
    panel.add_child(question_label)
    var choices := HBoxContainer.new()
    choices.add_theme_constant_override("separation", 14)
    panel.add_child(choices)
    for choice_text in ["Clarify", "Check policy", "Offer a next step"]:
        var button := Button.new()
        button.text = choice_text
        button.custom_minimum_size = Vector2(250, 56)
        button.pressed.connect(_respond.bind(choice_text))
        choices.add_child(button)
    response_label = Label.new()
    response_label.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    response_label.add_theme_font_size_override("font_size", 18)
    panel.add_child(response_label)
    var nav := HBoxContainer.new()
    panel.add_child(nav)
    var previous := Button.new()
    previous.text = "Previous scene"
    previous.pressed.connect(_move.bind(-1))
    nav.add_child(previous)
    var next := Button.new()
    next.text = "Next scene"
    next.pressed.connect(_move.bind(1))
    nav.add_child(next)
    _show_scene()

func _show_scene() -> void:
    var item: Dictionary = scenes[current_scene]
    title_label.text = "CUSTOMER SERVICE STUDIO  ·  SCENE %02d" % (current_scene + 1)
    customer_label.text = item.customer + "  /  " + item.title
    dialogue_label.text = "“" + item.line + "”"
    clue_label.text = "OBSERVE  ·  " + item.clue
    question_label.text = item.question
    response_label.text = "Choose a move, then explain which clue shaped your decision. Actor dialogue and captions are designed to align."

func _respond(choice: String) -> void:
    response_label.text = "You chose: %s. Explain what you would say next and what you need to verify before making a commitment." % choice

func _move(step: int) -> void:
    current_scene = posmod(current_scene + step, scenes.size())
    _show_scene()
