##
# A record with a prominence, which sets who can see it.
#
module Prominenceable
  extend ActiveSupport::Concern

  included do
    # A lambda, as a model can override .prominence_states after include
    validates_inclusion_of :prominence,
                           in: ->(record) { record.class.prominence_states }
  end

  def visibility
    raise NotImplementedError
  end

  module ClassMethods
    def prominence_states
      %w(normal requester_only hidden)
    end
  end
end
