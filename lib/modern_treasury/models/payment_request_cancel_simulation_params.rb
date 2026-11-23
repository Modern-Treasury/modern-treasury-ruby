# frozen_string_literal: true

module ModernTreasury
  module Models
    # @see ModernTreasury::Resources::PaymentRequests#cancel_simulation
    class PaymentRequestCancelSimulationParams < ModernTreasury::Internal::Type::BaseModel
      extend ModernTreasury::Internal::Type::RequestParameters::Converter
      include ModernTreasury::Internal::Type::RequestParameters

      # @!attribute id
      #
      #   @return [String]
      required :id, String

      # @!attribute status
      #
      #   @return [Symbol, ModernTreasury::Models::PaymentRequestCancelSimulationParams::Status]
      required :status, enum: -> { ModernTreasury::PaymentRequestCancelSimulationParams::Status }

      # @!method initialize(id:, status:, request_options: {})
      #   @param id [String]
      #   @param status [Symbol, ModernTreasury::Models::PaymentRequestCancelSimulationParams::Status]
      #   @param request_options [ModernTreasury::RequestOptions, Hash{Symbol=>Object}]

      module Status
        extend ModernTreasury::Internal::Type::Enum

        CANCELLED = :cancelled

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
