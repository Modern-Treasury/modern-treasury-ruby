# typed: strong

module ModernTreasury
  module Models
    class PaymentRequestListParams < ModernTreasury::Internal::Type::BaseModel
      extend ModernTreasury::Internal::Type::RequestParameters::Converter
      include ModernTreasury::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            ModernTreasury::PaymentRequestListParams,
            ModernTreasury::Internal::AnyHash
          )
        end

      sig { returns(T.nilable(String)) }
      attr_reader :id

      sig { params(id: String).void }
      attr_writer :id

      sig { returns(T.nilable(String)) }
      attr_accessor :after_cursor

      sig { returns(T.nilable(Time)) }
      attr_reader :created_at_end

      sig { params(created_at_end: Time).void }
      attr_writer :created_at_end

      sig { returns(T.nilable(Time)) }
      attr_reader :created_at_start

      sig { params(created_at_start: Time).void }
      attr_writer :created_at_start

      sig { returns(T.nilable(String)) }
      attr_reader :internal_account_id

      sig { params(internal_account_id: String).void }
      attr_writer :internal_account_id

      sig { returns(T.nilable(Integer)) }
      attr_reader :per_page

      sig { params(per_page: Integer).void }
      attr_writer :per_page

      sig do
        returns(
          T.nilable(ModernTreasury::PaymentRequestListParams::Status::OrSymbol)
        )
      end
      attr_reader :status

      sig do
        params(
          status: ModernTreasury::PaymentRequestListParams::Status::OrSymbol
        ).void
      end
      attr_writer :status

      sig do
        returns(
          T.nilable(ModernTreasury::PaymentRequestListParams::Type::OrSymbol)
        )
      end
      attr_reader :type

      sig do
        params(
          type: ModernTreasury::PaymentRequestListParams::Type::OrSymbol
        ).void
      end
      attr_writer :type

      sig do
        params(
          id: String,
          after_cursor: T.nilable(String),
          created_at_end: Time,
          created_at_start: Time,
          internal_account_id: String,
          per_page: Integer,
          status: ModernTreasury::PaymentRequestListParams::Status::OrSymbol,
          type: ModernTreasury::PaymentRequestListParams::Type::OrSymbol,
          request_options: ModernTreasury::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        id: nil,
        after_cursor: nil,
        created_at_end: nil,
        created_at_start: nil,
        internal_account_id: nil,
        per_page: nil,
        status: nil,
        type: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            id: String,
            after_cursor: T.nilable(String),
            created_at_end: Time,
            created_at_start: Time,
            internal_account_id: String,
            per_page: Integer,
            status: ModernTreasury::PaymentRequestListParams::Status::OrSymbol,
            type: ModernTreasury::PaymentRequestListParams::Type::OrSymbol,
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
            T.all(Symbol, ModernTreasury::PaymentRequestListParams::Status)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        APPROVED =
          T.let(
            :approved,
            ModernTreasury::PaymentRequestListParams::Status::TaggedSymbol
          )
        CANCELLED =
          T.let(
            :cancelled,
            ModernTreasury::PaymentRequestListParams::Status::TaggedSymbol
          )
        DECLINED =
          T.let(
            :declined,
            ModernTreasury::PaymentRequestListParams::Status::TaggedSymbol
          )
        PENDING =
          T.let(
            :pending,
            ModernTreasury::PaymentRequestListParams::Status::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              ModernTreasury::PaymentRequestListParams::Status::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      module Type
        extend ModernTreasury::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, ModernTreasury::PaymentRequestListParams::Type)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        WIRE =
          T.let(
            :wire,
            ModernTreasury::PaymentRequestListParams::Type::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              ModernTreasury::PaymentRequestListParams::Type::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end
    end
  end
end
