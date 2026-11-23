# typed: strong

module ModernTreasury
  module Resources
    class PaymentRequests
      # Gets an incoming wire drawdown request.
      sig do
        params(
          id: String,
          request_options: ModernTreasury::RequestOptions::OrHash
        ).returns(ModernTreasury::PaymentRequest)
      end
      def retrieve(
        # The ID of the payment request.
        id,
        request_options: {}
      )
      end

      # Approves or declines a pending wire drawdown request.
      sig do
        params(
          id: String,
          status: ModernTreasury::PaymentRequestUpdateParams::Status::OrSymbol,
          request_options: ModernTreasury::RequestOptions::OrHash
        ).returns(ModernTreasury::PaymentRequest)
      end
      def update(
        # The ID of the payment request.
        id,
        # Approve the request and create a wire payment order, or decline the request.
        status:,
        request_options: {}
      )
      end

      # Lists incoming wire drawdown requests.
      sig do
        params(
          id: String,
          after_cursor: T.nilable(String),
          created_at_end: Time,
          created_at_start: Time,
          internal_account_id: String,
          payment_type:
            ModernTreasury::PaymentRequestListParams::PaymentType::OrSymbol,
          per_page: Integer,
          status: ModernTreasury::PaymentRequestListParams::Status::OrSymbol,
          request_options: ModernTreasury::RequestOptions::OrHash
        ).returns(
          ModernTreasury::Internal::Page[ModernTreasury::PaymentRequest]
        )
      end
      def list(
        id: nil,
        after_cursor: nil,
        created_at_end: nil,
        created_at_start: nil,
        internal_account_id: nil,
        payment_type: nil,
        per_page: nil,
        status: nil,
        request_options: {}
      )
      end

      # Simulates cancellation of a pending wire drawdown request in sandbox.
      sig do
        params(
          id: String,
          status:
            ModernTreasury::PaymentRequestCancelSimulationParams::Status::OrSymbol,
          request_options: ModernTreasury::RequestOptions::OrHash
        ).returns(ModernTreasury::PaymentRequest)
      end
      def cancel_simulation(
        # The ID of the simulated payment request.
        id,
        status:,
        request_options: {}
      )
      end

      # Simulates receiving a wire drawdown request in sandbox.
      sig do
        params(
          amount: Integer,
          internal_account_id: String,
          requesting_account_number: String,
          requesting_party_name: String,
          requesting_routing_number: String,
          description: T.nilable(String),
          request_options: ModernTreasury::RequestOptions::OrHash
        ).returns(ModernTreasury::PaymentRequest)
      end
      def simulate(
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

      # @api private
      sig { params(client: ModernTreasury::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end
