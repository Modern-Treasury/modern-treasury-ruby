# frozen_string_literal: true

module ModernTreasury
  module Models
    # @see ModernTreasury::Resources::PaymentRequests#retrieve
    class PaymentRequest < ModernTreasury::Internal::Type::BaseModel
      # @!attribute id
      #
      #   @return [String]
      required :id, String

      # @!attribute amount
      #   Value in specified currency's smallest unit. e.g. $10 would be represented
      #   as 1000.
      #
      #   @return [Integer]
      required :amount, Integer

      # @!attribute created_at
      #
      #   @return [Time]
      required :created_at, Time

      # @!attribute currency
      #   Three-letter ISO currency code.
      #
      #   @return [Symbol, ModernTreasury::Models::Currency]
      required :currency, enum: -> { ModernTreasury::Currency }

      # @!attribute description
      #
      #   @return [String, nil]
      required :description, String, nil?: true

      # @!attribute internal_account_id
      #
      #   @return [String]
      required :internal_account_id, String

      # @!attribute live_mode
      #   This field will be true if this object exists in the live environment or false
      #   if it exists in the test environment.
      #
      #   @return [Boolean]
      required :live_mode, ModernTreasury::Internal::Type::Boolean

      # @!attribute object
      #
      #   @return [String]
      required :object, String

      # @!attribute payment_type
      #
      #   @return [Symbol, ModernTreasury::Models::PaymentRequest::PaymentType]
      required :payment_type, enum: -> { ModernTreasury::PaymentRequest::PaymentType }

      # @!attribute requesting_party_name
      #
      #   @return [String]
      required :requesting_party_name, String

      # @!attribute requesting_routing_number
      #
      #   @return [String]
      required :requesting_routing_number, String

      # @!attribute status
      #
      #   @return [Symbol, ModernTreasury::Models::PaymentRequest::Status]
      required :status, enum: -> { ModernTreasury::PaymentRequest::Status }

      # @!attribute updated_at
      #
      #   @return [Time]
      required :updated_at, Time

      # @!method initialize(id:, amount:, created_at:, currency:, description:, internal_account_id:, live_mode:, object:, payment_type:, requesting_party_name:, requesting_routing_number:, status:, updated_at:)
      #   Some parameter documentations has been truncated, see
      #   {ModernTreasury::Models::PaymentRequest} for more details.
      #
      #   @param id [String]
      #
      #   @param amount [Integer] Value in specified currency's smallest unit. e.g. $10 would be represented as 10
      #
      #   @param created_at [Time]
      #
      #   @param currency [Symbol, ModernTreasury::Models::Currency] Three-letter ISO currency code.
      #
      #   @param description [String, nil]
      #
      #   @param internal_account_id [String]
      #
      #   @param live_mode [Boolean] This field will be true if this object exists in the live environment or false i
      #
      #   @param object [String]
      #
      #   @param payment_type [Symbol, ModernTreasury::Models::PaymentRequest::PaymentType]
      #
      #   @param requesting_party_name [String]
      #
      #   @param requesting_routing_number [String]
      #
      #   @param status [Symbol, ModernTreasury::Models::PaymentRequest::Status]
      #
      #   @param updated_at [Time]

      # @see ModernTreasury::Models::PaymentRequest#payment_type
      module PaymentType
        extend ModernTreasury::Internal::Type::Enum

        WIRE = :wire
        RTP = :rtp

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # @see ModernTreasury::Models::PaymentRequest#status
      module Status
        extend ModernTreasury::Internal::Type::Enum

        APPROVED = :approved
        CANCELLED = :cancelled
        DECLINED = :declined
        PENDING = :pending

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
