module Prominenceable
  module Inherited
    ##
    # Says whether a message or an attachment is visible. It checks the
    # prominence of the record, then the visibility of the record it belongs
    # to, up to the request.
    #
    class Calculator
      def initialize(record, parent)
        @record = record
        @parent = parent
      end

      def public?
        @record.is_public? && @parent.present? && @parent.visibility.public?
      end
    end
  end
end
