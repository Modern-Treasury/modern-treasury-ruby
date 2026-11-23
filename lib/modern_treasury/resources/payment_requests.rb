# frozen_string_literal: true

module ModernTreasury
  module Resources
    class PaymentRequests
      # Gets an incoming wire drawdown request.
      #
      # @overload retrieve(id, request_options: {})
      #
      # @param id [String] The ID of the payment request.
      #
      # @param request_options [ModernTreasury::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ModernTreasury::Models::PaymentRequest]
      #
      # @see ModernTreasury::Models::PaymentRequestRetrieveParams
      def retrieve(id, params = {})
        @client.request(
          method: :get,
          path: ["api/payment_requests/%1$s", id],
          model: ModernTreasury::PaymentRequest,
          options: params[:request_options]
        )
      end

      # Approves or declines a pending wire drawdown request.
      #
      # @overload update(id, status:, request_options: {})
      #
      # @param id [String] The ID of the payment request.
      #
      # @param status [Symbol, ModernTreasury::Models::PaymentRequestUpdateParams::Status] Approve the request and create a wire payment order, or decline the request.
      #
      # @param request_options [ModernTreasury::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ModernTreasury::Models::PaymentRequest]
      #
      # @see ModernTreasury::Models::PaymentRequestUpdateParams
      def update(id, params)
        parsed, options = ModernTreasury::PaymentRequestUpdateParams.dump_request(params)
        @client.request(
          method: :patch,
          path: ["api/payment_requests/%1$s", id],
          body: parsed,
          model: ModernTreasury::PaymentRequest,
          options: options
        )
      end

      # Lists incoming wire drawdown requests.
      #
      # @overload list(id: nil, after_cursor: nil, created_at_end: nil, created_at_start: nil, internal_account_id: nil, payment_type: nil, per_page: nil, status: nil, request_options: {})
      #
      # @param id [String]
      # @param after_cursor [String, nil]
      # @param created_at_end [Time]
      # @param created_at_start [Time]
      # @param internal_account_id [String]
      # @param payment_type [Symbol, ModernTreasury::Models::PaymentRequestListParams::PaymentType]
      # @param per_page [Integer]
      # @param status [Symbol, ModernTreasury::Models::PaymentRequestListParams::Status]
      # @param request_options [ModernTreasury::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ModernTreasury::Internal::Page<ModernTreasury::Models::PaymentRequest>]
      #
      # @see ModernTreasury::Models::PaymentRequestListParams
      def list(params = {})
        parsed, options = ModernTreasury::PaymentRequestListParams.dump_request(params)
        query = ModernTreasury::Internal::Util.encode_query_params(parsed)
        @client.request(
          method: :get,
          path: "api/payment_requests",
          query: query,
          page: ModernTreasury::Internal::Page,
          model: ModernTreasury::PaymentRequest,
          options: options
        )
      end

      # Simulates cancellation of a pending wire drawdown request in sandbox.
      #
      # @overload cancel_simulation(id, status:, request_options: {})
      #
      # @param id [String] The ID of the simulated payment request.
      #
      # @param status [Symbol, ModernTreasury::Models::PaymentRequestCancelSimulationParams::Status]
      #
      # @param request_options [ModernTreasury::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ModernTreasury::Models::PaymentRequest]
      #
      # @see ModernTreasury::Models::PaymentRequestCancelSimulationParams
      def cancel_simulation(id, params)
        parsed, options = ModernTreasury::PaymentRequestCancelSimulationParams.dump_request(params)
        @client.request(
          method: :patch,
          path: ["api/simulations/payment_requests/%1$s", id],
          body: parsed,
          model: ModernTreasury::PaymentRequest,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {ModernTreasury::Models::PaymentRequestSimulateParams} for more details.
      #
      # Simulates receiving a wire drawdown request in sandbox.
      #
      # @overload simulate(amount:, internal_account_id:, requesting_account_number:, requesting_party_name:, requesting_routing_number:, description: nil, request_options: {})
      #
      # @param amount [Integer] Value in specified currency's smallest unit. e.g. $10 would be represented as 10
      #
      # @param internal_account_id [String]
      #
      # @param requesting_account_number [String]
      #
      # @param requesting_party_name [String]
      #
      # @param requesting_routing_number [String]
      #
      # @param description [String, nil] An optional description for internal use.
      #
      # @param request_options [ModernTreasury::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [ModernTreasury::Models::PaymentRequest]
      #
      # @see ModernTreasury::Models::PaymentRequestSimulateParams
      def simulate(params)
        parsed, options = ModernTreasury::PaymentRequestSimulateParams.dump_request(params)
        @client.request(
          method: :post,
          path: "api/simulations/payment_requests",
          body: parsed,
          model: ModernTreasury::PaymentRequest,
          options: options
        )
      end

      # @api private
      #
      # @param client [ModernTreasury::Client]
      def initialize(client:)
        @client = client
      end
    end
  end
end
