# frozen_string_literal: true

module ModernTreasury
  module Models
    # @see ModernTreasury::Resources::PaymentReferences#retrieve
    class PaymentReference < ModernTreasury::Internal::Type::BaseModel
      # @!attribute id
      #
      #   @return [String]
      required :id, String

      # @!attribute created_at
      #
      #   @return [Time]
      required :created_at, Time

      # @!attribute live_mode
      #   This field will be true if this object exists in the live environment or false
      #   if it exists in the test environment.
      #
      #   @return [Boolean]
      required :live_mode, ModernTreasury::Internal::Type::Boolean

      # @!attribute object
      #
      #   @return [String]
      required :object, String

      # @!attribute reference_number
      #   The actual reference number assigned by the bank.
      #
      #   @return [String]
      required :reference_number, String

      # @!attribute reference_number_type
      #   The type of reference number.
      #
      #   @return [Symbol, ModernTreasury::Models::PaymentReference::ReferenceNumberType]
      required :reference_number_type, enum: -> { ModernTreasury::PaymentReference::ReferenceNumberType }

      # @!attribute referenceable_id
      #   The id of the referenceable to search for. Must be accompanied by the
      #   referenceable_type or will return an error.
      #
      #   @return [String]
      required :referenceable_id, String

      # @!attribute referenceable_type
      #   One of the referenceable types. This must be accompanied by the id of the
      #   referenceable or will return an error.
      #
      #   @return [Symbol, ModernTreasury::Models::PaymentReference::ReferenceableType]
      required :referenceable_type, enum: -> { ModernTreasury::PaymentReference::ReferenceableType }

      # @!attribute updated_at
      #
      #   @return [Time]
      required :updated_at, Time

      # @!method initialize(id:, created_at:, live_mode:, object:, reference_number:, reference_number_type:, referenceable_id:, referenceable_type:, updated_at:)
      #   Some parameter documentations has been truncated, see
      #   {ModernTreasury::Models::PaymentReference} for more details.
      #
      #   @param id [String]
      #
      #   @param created_at [Time]
      #
      #   @param live_mode [Boolean] This field will be true if this object exists in the live environment or false i
      #
      #   @param object [String]
      #
      #   @param reference_number [String] The actual reference number assigned by the bank.
      #
      #   @param reference_number_type [Symbol, ModernTreasury::Models::PaymentReference::ReferenceNumberType] The type of reference number.
      #
      #   @param referenceable_id [String] The id of the referenceable to search for. Must be accompanied by the referencea
      #
      #   @param referenceable_type [Symbol, ModernTreasury::Models::PaymentReference::ReferenceableType] One of the referenceable types. This must be accompanied by the id of the refere
      #
      #   @param updated_at [Time]

      # The type of reference number.
      #
      # @see ModernTreasury::Models::PaymentReference#reference_number_type
      module ReferenceNumberType
        extend ModernTreasury::Internal::Type::Enum

        ACH_ORIGINAL_TRACE_NUMBER = :ach_original_trace_number
        ACH_TRACE_NUMBER = :ach_trace_number
        BANKPROV_PAYMENT_ACTIVITY_DATE = :bankprov_payment_activity_date
        BANKPROV_PAYMENT_ID = :bankprov_payment_id
        BLOCKCHAIN_TRANSACTION_HASH = :blockchain_transaction_hash
        BLOCKCHAIN_TRANSACTION_INDEX = :blockchain_transaction_index
        BNK_DEV_PRENOTIFICATION_ID = :bnk_dev_prenotification_id
        BNK_DEV_TRANSFER_ID = :bnk_dev_transfer_id
        BNY_MELLON_TRANSACTION_REFERENCE_NUMBER = :bny_mellon_transaction_reference_number
        BOFA_END_TO_END_ID = :bofa_end_to_end_id
        BOFA_NEFT_CLEARING_REFERENCE_NUMBER = :bofa_neft_clearing_reference_number
        BOFA_TRANSACTION_ID = :bofa_transaction_id
        CHECK_NUMBER = :check_number
        CHIPS_UID = :chips_uid
        CITIBANK_REFERENCE_NUMBER = :citibank_reference_number
        CITIBANK_WORLDLINK_CLEARING_SYSTEM_REFERENCE_NUMBER =
          :citibank_worldlink_clearing_system_reference_number
        CITIBANK_WORLDLINK_FNDREF = :citibank_worldlink_fndref
        COLUMN_FX_QUOTE_ID = :column_fx_quote_id
        COLUMN_REVERSAL_PAIR_TRANSFER_ID = :column_reversal_pair_transfer_id
        COLUMN_TRANSFER_ID = :column_transfer_id
        CROSS_RIVER_CARD_NETWORK = :cross_river_card_network
        CROSS_RIVER_CARD_TRACE_NUMBER = :cross_river_card_trace_number
        CROSS_RIVER_CORE_TRANSACTION_ID = :cross_river_core_transaction_id
        CROSS_RIVER_FED_BATCH_ID = :cross_river_fed_batch_id
        CROSS_RIVER_PAYMENT_ID = :cross_river_payment_id
        CROSS_RIVER_RETRIEVAL_REFERENCE_ID = :cross_river_retrieval_reference_id
        CROSS_RIVER_SERVICE_MESSAGE = :cross_river_service_message
        CROSS_RIVER_TRANSACTION_ID = :cross_river_transaction_id
        CURRENCYCLOUD_CONVERSION_ID = :currencycloud_conversion_id
        CURRENCYCLOUD_PAYMENT_ID = :currencycloud_payment_id
        EFT_TRACE_NUMBER = :eft_trace_number
        END_TO_END_IDENTIFICATION = :end_to_end_identification
        EVOLVE_CORE_BATCH = :evolve_core_batch
        EVOLVE_CORE_FILE_KEY = :evolve_core_file_key
        EVOLVE_CORE_SEQ = :evolve_core_seq
        EVOLVE_TRANSACTION_ID = :evolve_transaction_id
        FAKE_VENDOR_PAYMENT_ID = :fake_vendor_payment_id
        FEDWIRE_IMAD = :fedwire_imad
        FEDWIRE_OMAD = :fedwire_omad
        FIRST_REPUBLIC_INTERNAL_ID = :first_republic_internal_id
        GOLDMAN_SACHS_COLLECTION_REQUEST_ID = :goldman_sachs_collection_request_id
        GOLDMAN_SACHS_END_TO_END_ID = :goldman_sachs_end_to_end_id
        GOLDMAN_SACHS_PAYMENT_REQUEST_ID = :goldman_sachs_payment_request_id
        GOLDMAN_SACHS_REQUEST_ID = :goldman_sachs_request_id
        GOLDMAN_SACHS_UNIQUE_PAYMENT_ID = :goldman_sachs_unique_payment_id
        INSTRUCTION_IDENTIFICATION = :instruction_identification
        JPMC_CCN = :jpmc_ccn
        JPMC_CLEARING_SYSTEM_REFERENCE = :jpmc_clearing_system_reference
        JPMC_CUSTOMER_REFERENCE_ID = :jpmc_customer_reference_id
        JPMC_END_TO_END_ID = :jpmc_end_to_end_id
        JPMC_FIRM_ROOT_ID = :jpmc_firm_root_id
        JPMC_FX_TRN_ID = :jpmc_fx_trn_id
        JPMC_P3_ID = :jpmc_p3_id
        JPMC_PAYMENT_BATCH_ID = :jpmc_payment_batch_id
        JPMC_PAYMENT_INFORMATION_ID = :jpmc_payment_information_id
        JPMC_PAYMENT_RETURNED_DATETIME = :jpmc_payment_returned_datetime
        JPMC_TRANSACTION_REFERENCE_NUMBER = :jpmc_transaction_reference_number
        LOB_CHECK_ID = :lob_check_id
        OTHER = :other
        PARTIAL_SWIFT_MIR = :partial_swift_mir
        PAXOS_CRYPTO_WITHDRAWAL_ID = :paxos_crypto_withdrawal_id
        PAXOS_FIAT_WITHDRAWAL_ID = :paxos_fiat_withdrawal_id
        PAXOS_GROUP_ID = :paxos_group_id
        PAXOS_ORCHESTRATION_ID = :paxos_orchestration_id
        PAXOS_TRANSFER_ID = :paxos_transfer_id
        PNC_CLEARING_REFERENCE = :pnc_clearing_reference
        PNC_INSTRUCTION_ID = :pnc_instruction_id
        PNC_MULTIPAYMENT_ID = :pnc_multipayment_id
        PNC_PAYMENT_TRACE_ID = :pnc_payment_trace_id
        PNC_REQUEST_FOR_PAYMENT_ID = :pnc_request_for_payment_id
        PNC_TRANSACTION_REFERENCE_NUMBER = :pnc_transaction_reference_number
        RBC_WIRE_REFERENCE_ID = :rbc_wire_reference_id
        RETURN_IDENTIFICATION = :return_identification
        RTP_INSTRUCTION_ID = :rtp_instruction_id
        SILVERGATE_PAYMENT_ID = :silvergate_payment_id
        SVB_END_TO_END_ID = :svb_end_to_end_id
        SVB_PAYMENT_ID = :svb_payment_id
        SWIFT_MIR = :swift_mir
        SWIFT_UETR = :swift_uetr
        TRANSACTION_IDENTIFICATION = :transaction_identification
        TURNKEY_ACTIVITY_ID = :turnkey_activity_id
        TURNKEY_SEND_TRANSACTION_STATUS_ID = :turnkey_send_transaction_status_id
        UETR = :uetr
        UMB_PRODUCT_PARTNER_ACCOUNT_NUMBER = :umb_product_partner_account_number
        USBANK_PAYMENT_APPLICATION_REFERENCE_ID = :usbank_payment_application_reference_id
        USBANK_PAYMENT_ID = :usbank_payment_id
        USBANK_PENDING_RTP_PAYMENT_ID = :usbank_pending_rtp_payment_id
        USBANK_POSTED_RTP_PAYMENT_ID = :usbank_posted_rtp_payment_id
        USBANK_WIRE_APPLICATION_REFERENCE = :usbank_wire_application_reference
        WELLS_FARGO_END_TO_END_ID = :wells_fargo_end_to_end_id
        WELLS_FARGO_PAYMENT_ID = :wells_fargo_payment_id
        WELLS_FARGO_TRACE_NUMBER = :wells_fargo_trace_number
        WELLS_FARGO_UETR = :wells_fargo_uetr
        WESTERN_ALLIANCE_PAYMENT_ID = :western_alliance_payment_id
        WESTERN_ALLIANCE_TRANSACTION_ID = :western_alliance_transaction_id
        WESTERN_ALLIANCE_WIRE_CONFIRMATION_NUMBER = :western_alliance_wire_confirmation_number

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # One of the referenceable types. This must be accompanied by the id of the
      # referenceable or will return an error.
      #
      # @see ModernTreasury::Models::PaymentReference#referenceable_type
      module ReferenceableType
        extend ModernTreasury::Internal::Type::Enum

        PAYMENT_ORDER = :payment_order
        REVERSAL = :reversal
        RETURN = :return
        INCOMING_PAYMENT_DETAIL = :incoming_payment_detail
        TRANSACTION = :transaction
        PAYMENT_REQUEST = :payment_request

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
