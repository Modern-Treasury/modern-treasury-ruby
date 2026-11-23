# frozen_string_literal: true

module ModernTreasury
  module Models
    # @see ModernTreasury::Resources::PaymentRequests#update
    class PaymentRequestUpdateParams < ModernTreasury::Internal::Type::BaseModel
      extend ModernTreasury::Internal::Type::RequestParameters::Converter
      include ModernTreasury::Internal::Type::RequestParameters

      # @!attribute id
      #
      #   @return [String]
      required :id, String

      # @!attribute status
      #   Approve the request and create a wire payment order, or decline the request.
      #
      #   @return [Symbol, ModernTreasury::Models::PaymentRequestUpdateParams::Status]
      required :status, enum: -> { ModernTreasury::PaymentRequestUpdateParams::Status }

      # @!method initialize(id:, status:, request_options: {})
      #   @param id [String]
      #
      #   @param status [Symbol, ModernTreasury::Models::PaymentRequestUpdateParams::Status] Approve the request and create a wire payment order, or decline the request.
      #
      #   @param request_options [ModernTreasury::RequestOptions, Hash{Symbol=>Object}]

      # Approve the request and create a wire payment order, or decline the request.
      module Status
        extend ModernTreasury::Internal::Type::Enum

        APPROVED = :approved
        DECLINED = :declined

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
