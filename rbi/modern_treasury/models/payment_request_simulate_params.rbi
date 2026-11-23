# typed: strong

module ModernTreasury
  module Models
    class PaymentRequestSimulateParams < ModernTreasury::Internal::Type::BaseModel
      extend ModernTreasury::Internal::Type::RequestParameters::Converter
      include ModernTreasury::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            ModernTreasury::PaymentRequestSimulateParams,
            ModernTreasury::Internal::AnyHash
          )
        end

      # Value in specified currency's smallest unit. e.g. $10 would be represented
      # as 1000.
      sig { returns(Integer) }
      attr_accessor :amount

      sig { returns(String) }
      attr_accessor :internal_account_id

      sig { returns(String) }
      attr_accessor :requesting_account_number

      sig { returns(String) }
      attr_accessor :requesting_party_name

      sig { returns(String) }
      attr_accessor :requesting_routing_number

      # An optional description for internal use.
      sig { returns(T.nilable(String)) }
      attr_accessor :description

      sig do
        params(
          amount: Integer,
          internal_account_id: String,
          requesting_account_number: String,
          requesting_party_name: String,
          requesting_routing_number: String,
          description: T.nilable(String),
          request_options: ModernTreasury::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Value in specified currency's smallest unit. e.g. $10 would be represented
        # as 1000.
        amount:,
        internal_account_id:,
        requesting_account_number:,
        requesting_party_name:,
        requesting_routing_number:,
        # An optional description for internal use.
        description: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            amount: Integer,
            internal_account_id: String,
            requesting_account_number: String,
            requesting_party_name: String,
            requesting_routing_number: String,
            description: T.nilable(String),
            request_options: ModernTreasury::RequestOptions
          }
        )
      end
      def to_hash
      end
    end
  end
end
