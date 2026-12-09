module ApplicationHelper
  def icon(name)
    tag.i(class: "fa-solid fa-#{name}", aria: { hidden: true })
  end
end
