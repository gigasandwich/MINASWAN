module MessagesHelper
  # Font Awesome icon name for each kind of note
  KIND_ICONS = {
    thanks: "heart",
    shoutout: "star",
    encouragement: "seedling",
    advice: "lightbulb",
    to_matz: "envelope"
  }.freeze

  def kind_icon(kind)
    icon(KIND_ICONS.fetch(kind.to_s.to_sym, "circle"))
  end
end
