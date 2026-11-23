# frozen_string_literal: true

module ModernTreasury
  module Models
    # @see ModernTreasury::Resources::PaymentRequests#list
    class PaymentRequestListParams < ModernTreasury::Internal::Type::BaseModel
      extend ModernTreasury::Internal::Type::RequestParameters::Converter
      include ModernTreasury::Internal::Type::RequestParameters

      # @!attribute id
      #
      #   @return [String, nil]
      optional :id, String

      # @!attribute after_cursor
      #
      #   @return [String, nil]
      optional :after_cursor, String, nil?: true

      # @!attribute created_at_end
      #
      #   @return [Time, nil]
      optional :created_at_end, Time

      # @!attribute created_at_start
      #
      #   @return [Time, nil]
      optional :created_at_start, Time

      # @!attribute internal_account_id
      #
      #   @return [String, nil]
      optional :internal_account_id, String

      # @!attribute per_page
      #
      #   @return [Integer, nil]
      optional :per_page, Integer

      # @!attribute status
      #
      #   @return [Symbol, ModernTreasury::Models::PaymentRequestListParams::Status, nil]
      optional :status, enum: -> { ModernTreasury::PaymentRequestListParams::Status }

      # @!attribute type
      #
      #   @return [Symbol, ModernTreasury::Models::PaymentRequestListParams::Type, nil]
      optional :type, enum: -> { ModernTreasury::PaymentRequestListParams::Type }

      # @!method initialize(id: nil, after_cursor: nil, created_at_end: nil, created_at_start: nil, internal_account_id: nil, per_page: nil, status: nil, type: nil, request_options: {})
      #   @param id [String]
      #   @param after_cursor [String, nil]
      #   @param created_at_end [Time]
      #   @param created_at_start [Time]
      #   @param internal_account_id [String]
      #   @param per_page [Integer]
      #   @param status [Symbol, ModernTreasury::Models::PaymentRequestListParams::Status]
      #   @param type [Symbol, ModernTreasury::Models::PaymentRequestListParams::Type]
      #   @param request_options [ModernTreasury::RequestOptions, Hash{Symbol=>Object}]

      module Status
        extend ModernTreasury::Internal::Type::Enum

        APPROVED = :approved
        CANCELLED = :cancelled
        DECLINED = :declined
        PENDING = :pending

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      module Type
        extend ModernTreasury::Internal::Type::Enum

        WIRE = :wire

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
