# frozen_string_literal: true

module ModernTreasury
  module Models
    # @see ModernTreasury::Resources::PaymentRequests#simulate
    class PaymentRequestSimulateParams < ModernTreasury::Internal::Type::BaseModel
      extend ModernTreasury::Internal::Type::RequestParameters::Converter
      include ModernTreasury::Internal::Type::RequestParameters

      # @!attribute amount
      #   Value in specified currency's smallest unit. e.g. $10 would be represented
      #   as 1000.
      #
      #   @return [Integer]
      required :amount, Integer

      # @!attribute internal_account_id
      #
      #   @return [String]
      required :internal_account_id, String

      # @!attribute requesting_account_number
      #
      #   @return [String]
      required :requesting_account_number, String

      # @!attribute requesting_party_name
      #
      #   @return [String]
      required :requesting_party_name, String

      # @!attribute requesting_routing_number
      #
      #   @return [String]
      required :requesting_routing_number, String

      # @!attribute description
      #   An optional description for internal use.
      #
      #   @return [String, nil]
      optional :description, String, nil?: true

      # @!method initialize(amount:, internal_account_id:, requesting_account_number:, requesting_party_name:, requesting_routing_number:, description: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {ModernTreasury::Models::PaymentRequestSimulateParams} for more details.
      #
      #   @param amount [Integer] Value in specified currency's smallest unit. e.g. $10 would be represented as 10
      #
      #   @param internal_account_id [String]
      #
      #   @param requesting_account_number [String]
      #
      #   @param requesting_party_name [String]
      #
      #   @param requesting_routing_number [String]
      #
      #   @param description [String, nil] An optional description for internal use.
      #
      #   @param request_options [ModernTreasury::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end
