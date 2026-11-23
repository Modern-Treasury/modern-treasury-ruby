# typed: strong

module ModernTreasury
  module Models
    class PaymentRequestUpdateParams < ModernTreasury::Internal::Type::BaseModel
      extend ModernTreasury::Internal::Type::RequestParameters::Converter
      include ModernTreasury::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            ModernTreasury::PaymentRequestUpdateParams,
            ModernTreasury::Internal::AnyHash
          )
        end

      sig { returns(String) }
      attr_accessor :id

      # Approve the request and create a wire payment order, or decline the request.
      sig do
        returns(ModernTreasury::PaymentRequestUpdateParams::Status::OrSymbol)
      end
      attr_accessor :status

      sig do
        params(
          id: String,
          status: ModernTreasury::PaymentRequestUpdateParams::Status::OrSymbol,
          request_options: ModernTreasury::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        id:,
        # Approve the request and create a wire payment order, or decline the request.
        status:,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            id: String,
            status:
              ModernTreasury::PaymentRequestUpdateParams::Status::OrSymbol,
            request_options: ModernTreasury::RequestOptions
          }
        )
      end
      def to_hash
      end

      # Approve the request and create a wire payment order, or decline the request.
      module Status
        extend ModernTreasury::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, ModernTreasury::PaymentRequestUpdateParams::Status)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        APPROVED =
          T.let(
            :approved,
            ModernTreasury::PaymentRequestUpdateParams::Status::TaggedSymbol
          )
        DECLINED =
          T.let(
            :declined,
            ModernTreasury::PaymentRequestUpdateParams::Status::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              ModernTreasury::PaymentRequestUpdateParams::Status::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end
    end
  end
end
