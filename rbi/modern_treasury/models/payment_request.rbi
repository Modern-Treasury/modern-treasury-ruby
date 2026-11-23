# typed: strong

module ModernTreasury
  module Models
    class PaymentRequest < ModernTreasury::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(
            ModernTreasury::PaymentRequest,
            ModernTreasury::Internal::AnyHash
          )
        end

      sig { returns(String) }
      attr_accessor :id

      # Value in specified currency's smallest unit. e.g. $10 would be represented
      # as 1000.
      sig { returns(Integer) }
      attr_accessor :amount

      sig { returns(Time) }
      attr_accessor :created_at

      # Three-letter ISO currency code.
      sig { returns(ModernTreasury::Currency::TaggedSymbol) }
      attr_accessor :currency

      sig { returns(T.nilable(String)) }
      attr_accessor :description

      sig { returns(String) }
      attr_accessor :internal_account_id

      # This field will be true if this object exists in the live environment or false
      # if it exists in the test environment.
      sig { returns(T::Boolean) }
      attr_accessor :live_mode

      sig { returns(String) }
      attr_accessor :object

      sig { returns(ModernTreasury::PaymentRequest::PaymentType::TaggedSymbol) }
      attr_accessor :payment_type

      sig { returns(String) }
      attr_accessor :requesting_party_name

      sig { returns(String) }
      attr_accessor :requesting_routing_number

      sig { returns(ModernTreasury::PaymentRequest::Status::TaggedSymbol) }
      attr_accessor :status

      sig { returns(Time) }
      attr_accessor :updated_at

      sig do
        params(
          id: String,
          amount: Integer,
          created_at: Time,
          currency: ModernTreasury::Currency::OrSymbol,
          description: T.nilable(String),
          internal_account_id: String,
          live_mode: T::Boolean,
          object: String,
          payment_type: ModernTreasury::PaymentRequest::PaymentType::OrSymbol,
          requesting_party_name: String,
          requesting_routing_number: String,
          status: ModernTreasury::PaymentRequest::Status::OrSymbol,
          updated_at: Time
        ).returns(T.attached_class)
      end
      def self.new(
        id:,
        # Value in specified currency's smallest unit. e.g. $10 would be represented
        # as 1000.
        amount:,
        created_at:,
        # Three-letter ISO currency code.
        currency:,
        description:,
        internal_account_id:,
        # This field will be true if this object exists in the live environment or false
        # if it exists in the test environment.
        live_mode:,
        object:,
        payment_type:,
        requesting_party_name:,
        requesting_routing_number:,
        status:,
        updated_at:
      )
      end

      sig do
        override.returns(
          {
            id: String,
            amount: Integer,
            created_at: Time,
            currency: ModernTreasury::Currency::TaggedSymbol,
            description: T.nilable(String),
            internal_account_id: String,
            live_mode: T::Boolean,
            object: String,
            payment_type:
              ModernTreasury::PaymentRequest::PaymentType::TaggedSymbol,
            requesting_party_name: String,
            requesting_routing_number: String,
            status: ModernTreasury::PaymentRequest::Status::TaggedSymbol,
            updated_at: Time
          }
        )
      end
      def to_hash
      end

      module PaymentType
        extend ModernTreasury::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, ModernTreasury::PaymentRequest::PaymentType)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        WIRE =
          T.let(
            :wire,
            ModernTreasury::PaymentRequest::PaymentType::TaggedSymbol
          )
        RTP =
          T.let(:rtp, ModernTreasury::PaymentRequest::PaymentType::TaggedSymbol)

        sig do
          override.returns(
            T::Array[ModernTreasury::PaymentRequest::PaymentType::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      module Status
        extend ModernTreasury::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, ModernTreasury::PaymentRequest::Status) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        APPROVED =
          T.let(:approved, ModernTreasury::PaymentRequest::Status::TaggedSymbol)
        CANCELLED =
          T.let(
            :cancelled,
            ModernTreasury::PaymentRequest::Status::TaggedSymbol
          )
        DECLINED =
          T.let(:declined, ModernTreasury::PaymentRequest::Status::TaggedSymbol)
        PENDING =
          T.let(:pending, ModernTreasury::PaymentRequest::Status::TaggedSymbol)

        sig do
          override.returns(
            T::Array[ModernTreasury::PaymentRequest::Status::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
