module Prominenceable
  ##
  # A record that belongs to a request, such as a message or an attachment.
  #
  module Inherited
    extend ActiveSupport::Concern

    include Prominenceable

    included do
      strip_attributes only: [:prominence_reason]
    end

    def indexed_by_search?
      is_public?
    end

    def is_public?
      prominence == 'normal'
    end

    def visibility
      Calculator.new(self, prominence_parent)
    end
  end
end
