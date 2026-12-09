module MessagesHelper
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

  def page_window(page, pages)
    shown = [1, pages, *(page - 1..page + 1)]
    shown += [2, 3] if page <= 2
    shown += [pages - 2, pages - 1] if page >= pages - 1
    shown = shown.select { |n| n.between?(1, pages) }.uniq.sort

    shown.each_cons(2).flat_map do |a, b|
      case b - a
      when 1 then [a]
      when 2 then [a, a + 1]      # a lone hidden page is shown instead of "…"
      else [a, :gap]
      end
    end + [shown.last]
  end
end
