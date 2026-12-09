module ApplicationHelper
  # Font Awesome (free, solid) icon: icon("heart") => <i class="fa-solid fa-heart">
  def icon(name)
    tag.i(class: "fa-solid fa-#{name}", aria: { hidden: true })
  end
end
