class InfoRequest
  module Prominence
    class Calculator
      def initialize(info_request)
        @info_request = info_request
      end

      def public?
        %w(normal backpage).include?(to_s) && !@info_request.embargo
      end

      # Is this request hidden from some people?
      def private?
        %w(hidden requester_only).include?(to_s) || @info_request.embargo.present?
      end

      # Is this request visible only to admins and the requester?
      def requester_only?
        to_s == 'requester_only'
      end

      # Is this request visible only to admins?
      def hidden?
        to_s == 'hidden'
      end

      # The is_ names stay for themes that call prominence(decorate: true)
      alias is_public? public?
      alias is_private? private?
      alias is_requester_only? requester_only?
      alias is_hidden? hidden?

      def is_searchable?
        @info_request.indexed_by_search?
      end

      def to_s
        @info_request.read_attribute(:prominence)
      end
    end
  end
end
