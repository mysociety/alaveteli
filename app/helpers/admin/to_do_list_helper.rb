# Helpers for rendering admin to-do lists
module Admin::ToDoListHelper
  PER_PAGE = 20

  PRIORITY_IMPORTANT = %w[
    attention-messages
    embargoed-attention-messages
    attention-comments
    embargoed-attention-comments
    requires-admin
  ]

  PRIORITY_WARNING = %w[
    embargoed-requires-admin
    error-messages
    embargoed-error-messages
    holding-pen
  ]

  PRIORITY_INFO = %w[
    new-authorities
    update-authorities
  ]

  PRIORITY_NONE = %w[
    blank-contacts
    unclassified
  ]

  def todo_list_label_style(id)
    case id
    when *PRIORITY_NONE
      ''
    when *PRIORITY_INFO
      'label-info'
    when *PRIORITY_WARNING
      'label-warning'
    when *PRIORITY_IMPORTANT
      'label-important'
    else
      'label-important'
    end
  end

  def paginate_todo_list(items, id)
    page = todo_list_open?(id) ? params[:page].to_s.to_i : 1
    items.paginate(page: [page, 1].max, per_page: PER_PAGE)
  end

  def todo_list_body_class(id)
    class_names('accordion-body', 'collapse', in: todo_list_open?(id))
  end

  def todo_list_pagination(items, id)
    will_paginate(items, params: { list: id, anchor: id })
  end

  private

  def todo_list_open?(id)
    params[:list] == id
  end
end
