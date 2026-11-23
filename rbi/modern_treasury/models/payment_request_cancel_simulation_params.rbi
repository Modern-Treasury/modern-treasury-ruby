# typed: strong

module ModernTreasury
  module Models
    class PaymentRequestCancelSimulationParams < ModernTreasury::Internal::Type::BaseModel
      extend ModernTreasury::Internal::Type::RequestParameters::Converter
      include ModernTreasury::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            ModernTreasury::PaymentRequestCancelSimulationParams,
            ModernTreasury::Internal::AnyHash
          )
        end

      sig { returns(String) }
      attr_accessor :id

      sig do
        returns(
          ModernTreasury::PaymentRequestCancelSimulationParams::Status::OrSymbol
        )
      end
      attr_accessor :status

      sig do
        params(
          id: String,
          status:
            ModernTreasury::PaymentRequestCancelSimulationParams::Status::OrSymbol,
          request_options: ModernTreasury::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(id:, status:, request_options: {})
      end

      sig do
        override.returns(
          {
            id: String,
            status:
              ModernTreasury::PaymentRequestCancelSimulationParams::Status::OrSymbol,
            request_options: ModernTreasury::RequestOptions
          }
        )
      end
      def to_hash
      end

      module Status
        extend ModernTreasury::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(
              Symbol,
              ModernTreasury::PaymentRequestCancelSimulationParams::Status
            )
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        CANCELLED =
          T.let(
            :cancelled,
            ModernTreasury::PaymentRequestCancelSimulationParams::Status::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              ModernTreasury::PaymentRequestCancelSimulationParams::Status::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end
    end
  end
end
