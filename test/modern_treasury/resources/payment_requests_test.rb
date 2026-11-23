# frozen_string_literal: true

require_relative "../test_helper"

class ModernTreasury::Test::Resources::PaymentRequestsTest < ModernTreasury::Test::ResourceTest
  def test_retrieve
    response = @modern_treasury.payment_requests.retrieve("id")

    assert_pattern do
      response => ModernTreasury::PaymentRequest
    end

    assert_pattern do
      response => {
        id: String,
        amount: Integer,
        created_at: Time,
        currency: ModernTreasury::Currency,
        description: String | nil,
        internal_account_id: String,
        live_mode: ModernTreasury::Internal::Type::Boolean,
        object: String,
        payment_type: ModernTreasury::PaymentRequest::PaymentType,
        requesting_party_name: String,
        requesting_routing_number: String,
        status: ModernTreasury::PaymentRequest::Status,
        updated_at: Time
      }
    end
  end

  def test_update_required_params
    response = @modern_treasury.payment_requests.update("id", status: :approved)

    assert_pattern do
      response => ModernTreasury::PaymentRequest
    end

    assert_pattern do
      response => {
        id: String,
        amount: Integer,
        created_at: Time,
        currency: ModernTreasury::Currency,
        description: String | nil,
        internal_account_id: String,
        live_mode: ModernTreasury::Internal::Type::Boolean,
        object: String,
        payment_type: ModernTreasury::PaymentRequest::PaymentType,
        requesting_party_name: String,
        requesting_routing_number: String,
        status: ModernTreasury::PaymentRequest::Status,
        updated_at: Time
      }
    end
  end

  def test_list
    response = @modern_treasury.payment_requests.list

    assert_pattern do
      response => ModernTreasury::Internal::Page
    end

    row = response.to_enum.first
    return if row.nil?

    assert_pattern do
      row => ModernTreasury::PaymentRequest
    end

    assert_pattern do
      row => {
        id: String,
        amount: Integer,
        created_at: Time,
        currency: ModernTreasury::Currency,
        description: String | nil,
        internal_account_id: String,
        live_mode: ModernTreasury::Internal::Type::Boolean,
        object: String,
        payment_type: ModernTreasury::PaymentRequest::PaymentType,
        requesting_party_name: String,
        requesting_routing_number: String,
        status: ModernTreasury::PaymentRequest::Status,
        updated_at: Time
      }
    end
  end

  def test_cancel_simulation_required_params
    response = @modern_treasury.payment_requests.cancel_simulation("id", status: :cancelled)

    assert_pattern do
      response => ModernTreasury::PaymentRequest
    end

    assert_pattern do
      response => {
        id: String,
        amount: Integer,
        created_at: Time,
        currency: ModernTreasury::Currency,
        description: String | nil,
        internal_account_id: String,
        live_mode: ModernTreasury::Internal::Type::Boolean,
        object: String,
        payment_type: ModernTreasury::PaymentRequest::PaymentType,
        requesting_party_name: String,
        requesting_routing_number: String,
        status: ModernTreasury::PaymentRequest::Status,
        updated_at: Time
      }
    end
  end

  def test_simulate_required_params
    response =
      @modern_treasury.payment_requests.simulate(
        amount: 0,
        internal_account_id: "182bd5e5-6e1a-4fe4-a799-aa6d9a6ab26e",
        requesting_account_number: "requesting_account_number",
        requesting_party_name: "requesting_party_name",
        requesting_routing_number: "requesting_routing_number"
      )

    assert_pattern do
      response => ModernTreasury::PaymentRequest
    end

    assert_pattern do
      response => {
        id: String,
        amount: Integer,
        created_at: Time,
        currency: ModernTreasury::Currency,
        description: String | nil,
        internal_account_id: String,
        live_mode: ModernTreasury::Internal::Type::Boolean,
        object: String,
        payment_type: ModernTreasury::PaymentRequest::PaymentType,
        requesting_party_name: String,
        requesting_routing_number: String,
        status: ModernTreasury::PaymentRequest::Status,
        updated_at: Time
      }
    end
  end
end
