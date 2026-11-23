# typed: strong

module ModernTreasury
  module Models
    class PaymentOrderCreateParams < ModernTreasury::Internal::Type::BaseModel
      extend ModernTreasury::Internal::Type::RequestParameters::Converter
      include ModernTreasury::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(
            ModernTreasury::PaymentOrderCreateParams,
            ModernTreasury::Internal::AnyHash
          )
        end

      # Value in specified currency's smallest unit. e.g. $10 would be represented as
      # 1000 (cents). For RTP, the maximum amount allowed by the network is $10,000,000.
      sig { returns(Integer) }
      attr_accessor :amount

      # One of `credit`, `debit`. Describes the direction money is flowing in the
      # transaction. A `credit` moves money from your account to someone else's. A
      # `debit` pulls money from someone else's account to your own. Note that wire,
      # rtp, and check payments will always be `credit`.
      sig do
        returns(ModernTreasury::PaymentOrderCreateParams::Direction::OrSymbol)
      end
      attr_accessor :direction

      # The ID of one of your organization's internal accounts.
      sig { returns(String) }
      attr_accessor :originating_account_id

      # One of `ach`, `se_bankgirot`, `eft`, `wire`, `check`, `book`, `rtp`, `sepa`,
      # `bacs`, `au_becs`, `neft`, `nics`, `nz_national_clearing_code`, `sic`, `zengin`.
      sig { returns(ModernTreasury::PaymentOrderType::OrSymbol) }
      attr_accessor :type

      sig do
        returns(T.nilable(ModernTreasury::PaymentOrderCreateParams::Accounting))
      end
      attr_reader :accounting

      sig do
        params(
          accounting:
            ModernTreasury::PaymentOrderCreateParams::Accounting::OrHash
        ).void
      end
      attr_writer :accounting

      # The ID of one of your accounting categories. Note that these will only be
      # accessible if your accounting system has been connected.
      sig { returns(T.nilable(String)) }
      attr_accessor :accounting_category_id

      # The ID of one of your accounting ledger classes. Note that these will only be
      # accessible if your accounting system has been connected.
      sig { returns(T.nilable(String)) }
      attr_accessor :accounting_ledger_class_id

      # The party that will pay the fees for the payment order. See
      # https://docs.moderntreasury.com/payments/docs/charge-bearer to understand the
      # differences between the options.
      sig do
        returns(
          T.nilable(
            ModernTreasury::PaymentOrderCreateParams::ChargeBearer::OrSymbol
          )
        )
      end
      attr_accessor :charge_bearer

      # Defaults to the currency of the originating account.
      sig { returns(T.nilable(ModernTreasury::Currency::OrSymbol)) }
      attr_reader :currency

      sig { params(currency: ModernTreasury::Currency::OrSymbol).void }
      attr_writer :currency

      # An optional description for internal use.
      sig { returns(T.nilable(String)) }
      attr_accessor :description

      # An array of documents to be attached to the payment order. Note that if you
      # attach documents, the request's content type must be `multipart/form-data`.
      sig do
        returns(
          T.nilable(
            T::Array[ModernTreasury::PaymentOrderCreateParams::Document]
          )
        )
      end
      attr_reader :documents

      sig do
        params(
          documents:
            T::Array[ModernTreasury::PaymentOrderCreateParams::Document::OrHash]
        ).void
      end
      attr_writer :documents

      # Date transactions are to be posted to the participants' account. Defaults to the
      # current business day or the next business day if the current day is a bank
      # holiday or weekend. Format: yyyy-mm-dd.
      sig { returns(T.nilable(Date)) }
      attr_reader :effective_date

      sig { params(effective_date: Date).void }
      attr_writer :effective_date

      # A unique identifier passed through to the receiving bank. Only supported for
      # `ach` (maximum 15 characters) and `wire` (maximum 35 characters). If not
      # provided, Modern Treasury generates one. Some banks may truncate this value or
      # use their own identifier instead.
      sig { returns(T.nilable(String)) }
      attr_accessor :end_to_end_id

      # RFP payments require an expires_at. This value must be past the effective_date.
      sig { returns(T.nilable(Time)) }
      attr_accessor :expires_at

      # An optional user-defined 180 character unique identifier.
      sig { returns(T.nilable(String)) }
      attr_accessor :external_id

      # A payment type to fallback to if the original type is not valid for the
      # receiving account. Currently, this only supports falling back from RTP to ACH
      # (type=rtp and fallback_type=ach)
      sig do
        returns(
          T.nilable(
            ModernTreasury::PaymentOrderCreateParams::FallbackType::OrSymbol
          )
        )
      end
      attr_reader :fallback_type

      sig do
        params(
          fallback_type:
            ModernTreasury::PaymentOrderCreateParams::FallbackType::OrSymbol
        ).void
      end
      attr_writer :fallback_type

      # If present, indicates a specific foreign exchange contract number that has been
      # generated by your financial institution.
      sig { returns(T.nilable(String)) }
      attr_accessor :foreign_exchange_contract

      # Indicates the type of FX transfer to initiate, can be either
      # `variable_to_fixed`, `fixed_to_variable`, or `null` if the payment order
      # currency matches the originating account currency.
      sig do
        returns(
          T.nilable(
            ModernTreasury::PaymentOrderCreateParams::ForeignExchangeIndicator::OrSymbol
          )
        )
      end
      attr_accessor :foreign_exchange_indicator

      # Specifies a ledger transaction object that will be created with the payment
      # order. If the ledger transaction cannot be created, then the payment order
      # creation will fail. The resulting ledger transaction will mirror the status of
      # the payment order.
      sig { returns(T.nilable(ModernTreasury::LedgerTransactionCreateRequest)) }
      attr_reader :ledger_transaction

      sig do
        params(
          ledger_transaction:
            ModernTreasury::LedgerTransactionCreateRequest::OrHash
        ).void
      end
      attr_writer :ledger_transaction

      # Either ledger_transaction or ledger_transaction_id can be provided. Only a
      # pending ledger transaction can be attached upon payment order creation. Once the
      # payment order is created, the status of the ledger transaction tracks the
      # payment order automatically.
      sig { returns(T.nilable(String)) }
      attr_reader :ledger_transaction_id

      sig { params(ledger_transaction_id: String).void }
      attr_writer :ledger_transaction_id

      # An array of line items that must sum up to the amount of the payment order.
      sig do
        returns(
          T.nilable(
            T::Array[ModernTreasury::PaymentOrderCreateParams::LineItem]
          )
        )
      end
      attr_reader :line_items

      sig do
        params(
          line_items:
            T::Array[ModernTreasury::PaymentOrderCreateParams::LineItem::OrHash]
        ).void
      end
      attr_writer :line_items

      # Additional data represented as key-value pairs. Both the key and value must be
      # strings.
      sig { returns(T.nilable(T::Hash[Symbol, String])) }
      attr_reader :metadata

      sig { params(metadata: T::Hash[Symbol, String]).void }
      attr_writer :metadata

      # A boolean to determine if NSF Protection is enabled for this payment order. Note
      # that this setting must also be turned on in your organization settings page.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :nsf_protected

      sig { params(nsf_protected: T::Boolean).void }
      attr_writer :nsf_protected

      # If present, this address will override the default originating party address
      # used on the payment order. This works across all payment types.
      sig do
        returns(
          T.nilable(
            ModernTreasury::PaymentOrderCreateParams::OriginatingPartyAddress
          )
        )
      end
      attr_reader :originating_party_address

      sig do
        params(
          originating_party_address:
            T.nilable(
              ModernTreasury::PaymentOrderCreateParams::OriginatingPartyAddress::OrHash
            )
        ).void
      end
      attr_writer :originating_party_address

      # If present, this will replace your default company name on receiver's bank
      # statement. This field can only be used for ACH payments currently. For ACH, only
      # the first 16 characters of this string will be used. Any additional characters
      # will be truncated.
      sig { returns(T.nilable(String)) }
      attr_accessor :originating_party_name

      # Secondary name for the legal entity making the payment. Can be used for e.g.
      # check signatures where the originating party wishes to retain their company's
      # display name but use an employee's name for the signature.
      sig { returns(T.nilable(String)) }
      attr_accessor :originating_secondary_party_name

      sig { returns(T.nilable(String)) }
      attr_reader :payment_request_id

      sig { params(payment_request_id: String).void }
      attr_writer :payment_request_id

      # Either `normal` or `high`. For ACH and EFT payments, `high` represents a
      # same-day ACH or EFT transfer, respectively. For check payments, `high` can mean
      # an overnight check rather than standard mail.
      sig do
        returns(
          T.nilable(
            ModernTreasury::PaymentOrderCreateParams::Priority::OrSymbol
          )
        )
      end
      attr_reader :priority

      sig do
        params(
          priority: ModernTreasury::PaymentOrderCreateParams::Priority::OrSymbol
        ).void
      end
      attr_writer :priority

      # If present, Modern Treasury will not process the payment until after this time.
      # If `process_after` is past the cutoff for `effective_date`, `process_after` will
      # take precedence and `effective_date` will automatically update to reflect the
      # earliest possible sending date after `process_after`. Format is ISO8601
      # timestamp.
      sig { returns(T.nilable(Time)) }
      attr_accessor :process_after

      # For `wire`, this is usually the purpose which is transmitted via the
      # "InstrForDbtrAgt" field in the ISO20022 file. For `eft`, this field is the 3
      # digit CPA Code that will be attached to the payment.
      sig { returns(T.nilable(String)) }
      attr_accessor :purpose

      # Either `receiving_account` or `receiving_account_id` must be present. When using
      # `receiving_account_id`, you may pass the id of an external account or an
      # internal account.
      sig do
        returns(
          T.nilable(ModernTreasury::PaymentOrderCreateParams::ReceivingAccount)
        )
      end
      attr_reader :receiving_account

      sig do
        params(
          receiving_account:
            ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::OrHash
        ).void
      end
      attr_writer :receiving_account

      # Either `receiving_account` or `receiving_account_id` must be present. When using
      # `receiving_account_id`, you may pass the id of an external account or an
      # internal account.
      sig { returns(T.nilable(String)) }
      attr_reader :receiving_account_id

      sig { params(receiving_account_id: String).void }
      attr_writer :receiving_account_id

      # One of `unreconciled`, `tentatively_reconciled` or `reconciled`.
      sig do
        returns(
          T.nilable(
            ModernTreasury::PaymentOrderCreateParams::ReconciliationStatus::OrSymbol
          )
        )
      end
      attr_reader :reconciliation_status

      sig do
        params(
          reconciliation_status:
            ModernTreasury::PaymentOrderCreateParams::ReconciliationStatus::OrSymbol
        ).void
      end
      attr_writer :reconciliation_status

      # For `ach`, this field will be passed through on an addenda record. For `wire`
      # payments the field will be passed through as the "Originator to Beneficiary
      # Information", also known as OBI or Fedwire tag 6000.
      sig { returns(T.nilable(String)) }
      attr_accessor :remittance_information

      # Send an email to the counterparty when the payment order is sent to the bank. If
      # `null`, `send_remittance_advice` on the Counterparty is used.
      sig { returns(T.nilable(T::Boolean)) }
      attr_accessor :send_remittance_advice

      # An optional descriptor which will appear in the receiver's statement. For
      # `check` payments this field will be used as the memo line. For `ach` the maximum
      # length is 10 characters. Note that for ACH payments, the name on your bank
      # account will be included automatically by the bank, so you can use the
      # characters for other useful information. For `eft` the maximum length is 15
      # characters.
      sig { returns(T.nilable(String)) }
      attr_accessor :statement_descriptor

      # An additional layer of classification for the type of payment order you are
      # doing. This field is only used for `ach` payment orders currently. For `ach`
      # payment orders, the `subtype` represents the SEC code. We currently support
      # `CCD`, `PPD`, `IAT`, `CTX`, `WEB`, `CIE`, and `TEL`.
      sig { returns(T.nilable(ModernTreasury::PaymentOrderSubtype::OrSymbol)) }
      attr_accessor :subtype

      # A flag that determines whether a payment order should go through transaction
      # monitoring.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :transaction_monitoring_enabled

      sig { params(transaction_monitoring_enabled: T::Boolean).void }
      attr_writer :transaction_monitoring_enabled

      # The ultimate originating account ID. Can be a `virtual_account` or
      # `internal_account`.
      sig { returns(T.nilable(String)) }
      attr_reader :ultimate_originating_account_id

      sig { params(ultimate_originating_account_id: String).void }
      attr_writer :ultimate_originating_account_id

      # Address of the ultimate originator of the payment order.
      sig do
        returns(
          T.nilable(
            ModernTreasury::PaymentOrderCreateParams::UltimateOriginatingPartyAddress
          )
        )
      end
      attr_reader :ultimate_originating_party_address

      sig do
        params(
          ultimate_originating_party_address:
            T.nilable(
              ModernTreasury::PaymentOrderCreateParams::UltimateOriginatingPartyAddress::OrHash
            )
        ).void
      end
      attr_writer :ultimate_originating_party_address

      # Identifier of the ultimate originator of the payment order.
      sig { returns(T.nilable(String)) }
      attr_accessor :ultimate_originating_party_identifier

      # Name of the ultimate originator of the payment order.
      sig { returns(T.nilable(String)) }
      attr_accessor :ultimate_originating_party_name

      # Identifier of the ultimate funds recipient.
      sig { returns(T.nilable(String)) }
      attr_accessor :ultimate_receiving_party_identifier

      # Name of the ultimate funds recipient.
      sig { returns(T.nilable(String)) }
      attr_accessor :ultimate_receiving_party_name

      # Additional vendor specific fields for this payment. Data must be represented as
      # key-value pairs.
      sig { returns(T.nilable(T::Hash[Symbol, T.anything])) }
      attr_reader :vendor_attributes

      sig { params(vendor_attributes: T::Hash[Symbol, T.anything]).void }
      attr_writer :vendor_attributes

      sig do
        params(
          amount: Integer,
          direction:
            ModernTreasury::PaymentOrderCreateParams::Direction::OrSymbol,
          originating_account_id: String,
          type: ModernTreasury::PaymentOrderType::OrSymbol,
          accounting:
            ModernTreasury::PaymentOrderCreateParams::Accounting::OrHash,
          accounting_category_id: T.nilable(String),
          accounting_ledger_class_id: T.nilable(String),
          charge_bearer:
            T.nilable(
              ModernTreasury::PaymentOrderCreateParams::ChargeBearer::OrSymbol
            ),
          currency: ModernTreasury::Currency::OrSymbol,
          description: T.nilable(String),
          documents:
            T::Array[
              ModernTreasury::PaymentOrderCreateParams::Document::OrHash
            ],
          effective_date: Date,
          end_to_end_id: T.nilable(String),
          expires_at: T.nilable(Time),
          external_id: T.nilable(String),
          fallback_type:
            ModernTreasury::PaymentOrderCreateParams::FallbackType::OrSymbol,
          foreign_exchange_contract: T.nilable(String),
          foreign_exchange_indicator:
            T.nilable(
              ModernTreasury::PaymentOrderCreateParams::ForeignExchangeIndicator::OrSymbol
            ),
          ledger_transaction:
            ModernTreasury::LedgerTransactionCreateRequest::OrHash,
          ledger_transaction_id: String,
          line_items:
            T::Array[
              ModernTreasury::PaymentOrderCreateParams::LineItem::OrHash
            ],
          metadata: T::Hash[Symbol, String],
          nsf_protected: T::Boolean,
          originating_party_address:
            T.nilable(
              ModernTreasury::PaymentOrderCreateParams::OriginatingPartyAddress::OrHash
            ),
          originating_party_name: T.nilable(String),
          originating_secondary_party_name: T.nilable(String),
          payment_request_id: String,
          priority:
            ModernTreasury::PaymentOrderCreateParams::Priority::OrSymbol,
          process_after: T.nilable(Time),
          purpose: T.nilable(String),
          receiving_account:
            ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::OrHash,
          receiving_account_id: String,
          reconciliation_status:
            ModernTreasury::PaymentOrderCreateParams::ReconciliationStatus::OrSymbol,
          remittance_information: T.nilable(String),
          send_remittance_advice: T.nilable(T::Boolean),
          statement_descriptor: T.nilable(String),
          subtype: T.nilable(ModernTreasury::PaymentOrderSubtype::OrSymbol),
          transaction_monitoring_enabled: T::Boolean,
          ultimate_originating_account_id: String,
          ultimate_originating_party_address:
            T.nilable(
              ModernTreasury::PaymentOrderCreateParams::UltimateOriginatingPartyAddress::OrHash
            ),
          ultimate_originating_party_identifier: T.nilable(String),
          ultimate_originating_party_name: T.nilable(String),
          ultimate_receiving_party_identifier: T.nilable(String),
          ultimate_receiving_party_name: T.nilable(String),
          vendor_attributes: T::Hash[Symbol, T.anything],
          request_options: ModernTreasury::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Value in specified currency's smallest unit. e.g. $10 would be represented as
        # 1000 (cents). For RTP, the maximum amount allowed by the network is $10,000,000.
        amount:,
        # One of `credit`, `debit`. Describes the direction money is flowing in the
        # transaction. A `credit` moves money from your account to someone else's. A
        # `debit` pulls money from someone else's account to your own. Note that wire,
        # rtp, and check payments will always be `credit`.
        direction:,
        # The ID of one of your organization's internal accounts.
        originating_account_id:,
        # One of `ach`, `se_bankgirot`, `eft`, `wire`, `check`, `book`, `rtp`, `sepa`,
        # `bacs`, `au_becs`, `neft`, `nics`, `nz_national_clearing_code`, `sic`, `zengin`.
        type:,
        accounting: nil,
        # The ID of one of your accounting categories. Note that these will only be
        # accessible if your accounting system has been connected.
        accounting_category_id: nil,
        # The ID of one of your accounting ledger classes. Note that these will only be
        # accessible if your accounting system has been connected.
        accounting_ledger_class_id: nil,
        # The party that will pay the fees for the payment order. See
        # https://docs.moderntreasury.com/payments/docs/charge-bearer to understand the
        # differences between the options.
        charge_bearer: nil,
        # Defaults to the currency of the originating account.
        currency: nil,
        # An optional description for internal use.
        description: nil,
        # An array of documents to be attached to the payment order. Note that if you
        # attach documents, the request's content type must be `multipart/form-data`.
        documents: nil,
        # Date transactions are to be posted to the participants' account. Defaults to the
        # current business day or the next business day if the current day is a bank
        # holiday or weekend. Format: yyyy-mm-dd.
        effective_date: nil,
        # A unique identifier passed through to the receiving bank. Only supported for
        # `ach` (maximum 15 characters) and `wire` (maximum 35 characters). If not
        # provided, Modern Treasury generates one. Some banks may truncate this value or
        # use their own identifier instead.
        end_to_end_id: nil,
        # RFP payments require an expires_at. This value must be past the effective_date.
        expires_at: nil,
        # An optional user-defined 180 character unique identifier.
        external_id: nil,
        # A payment type to fallback to if the original type is not valid for the
        # receiving account. Currently, this only supports falling back from RTP to ACH
        # (type=rtp and fallback_type=ach)
        fallback_type: nil,
        # If present, indicates a specific foreign exchange contract number that has been
        # generated by your financial institution.
        foreign_exchange_contract: nil,
        # Indicates the type of FX transfer to initiate, can be either
        # `variable_to_fixed`, `fixed_to_variable`, or `null` if the payment order
        # currency matches the originating account currency.
        foreign_exchange_indicator: nil,
        # Specifies a ledger transaction object that will be created with the payment
        # order. If the ledger transaction cannot be created, then the payment order
        # creation will fail. The resulting ledger transaction will mirror the status of
        # the payment order.
        ledger_transaction: nil,
        # Either ledger_transaction or ledger_transaction_id can be provided. Only a
        # pending ledger transaction can be attached upon payment order creation. Once the
        # payment order is created, the status of the ledger transaction tracks the
        # payment order automatically.
        ledger_transaction_id: nil,
        # An array of line items that must sum up to the amount of the payment order.
        line_items: nil,
        # Additional data represented as key-value pairs. Both the key and value must be
        # strings.
        metadata: nil,
        # A boolean to determine if NSF Protection is enabled for this payment order. Note
        # that this setting must also be turned on in your organization settings page.
        nsf_protected: nil,
        # If present, this address will override the default originating party address
        # used on the payment order. This works across all payment types.
        originating_party_address: nil,
        # If present, this will replace your default company name on receiver's bank
        # statement. This field can only be used for ACH payments currently. For ACH, only
        # the first 16 characters of this string will be used. Any additional characters
        # will be truncated.
        originating_party_name: nil,
        # Secondary name for the legal entity making the payment. Can be used for e.g.
        # check signatures where the originating party wishes to retain their company's
        # display name but use an employee's name for the signature.
        originating_secondary_party_name: nil,
        payment_request_id: nil,
        # Either `normal` or `high`. For ACH and EFT payments, `high` represents a
        # same-day ACH or EFT transfer, respectively. For check payments, `high` can mean
        # an overnight check rather than standard mail.
        priority: nil,
        # If present, Modern Treasury will not process the payment until after this time.
        # If `process_after` is past the cutoff for `effective_date`, `process_after` will
        # take precedence and `effective_date` will automatically update to reflect the
        # earliest possible sending date after `process_after`. Format is ISO8601
        # timestamp.
        process_after: nil,
        # For `wire`, this is usually the purpose which is transmitted via the
        # "InstrForDbtrAgt" field in the ISO20022 file. For `eft`, this field is the 3
        # digit CPA Code that will be attached to the payment.
        purpose: nil,
        # Either `receiving_account` or `receiving_account_id` must be present. When using
        # `receiving_account_id`, you may pass the id of an external account or an
        # internal account.
        receiving_account: nil,
        # Either `receiving_account` or `receiving_account_id` must be present. When using
        # `receiving_account_id`, you may pass the id of an external account or an
        # internal account.
        receiving_account_id: nil,
        # One of `unreconciled`, `tentatively_reconciled` or `reconciled`.
        reconciliation_status: nil,
        # For `ach`, this field will be passed through on an addenda record. For `wire`
        # payments the field will be passed through as the "Originator to Beneficiary
        # Information", also known as OBI or Fedwire tag 6000.
        remittance_information: nil,
        # Send an email to the counterparty when the payment order is sent to the bank. If
        # `null`, `send_remittance_advice` on the Counterparty is used.
        send_remittance_advice: nil,
        # An optional descriptor which will appear in the receiver's statement. For
        # `check` payments this field will be used as the memo line. For `ach` the maximum
        # length is 10 characters. Note that for ACH payments, the name on your bank
        # account will be included automatically by the bank, so you can use the
        # characters for other useful information. For `eft` the maximum length is 15
        # characters.
        statement_descriptor: nil,
        # An additional layer of classification for the type of payment order you are
        # doing. This field is only used for `ach` payment orders currently. For `ach`
        # payment orders, the `subtype` represents the SEC code. We currently support
        # `CCD`, `PPD`, `IAT`, `CTX`, `WEB`, `CIE`, and `TEL`.
        subtype: nil,
        # A flag that determines whether a payment order should go through transaction
        # monitoring.
        transaction_monitoring_enabled: nil,
        # The ultimate originating account ID. Can be a `virtual_account` or
        # `internal_account`.
        ultimate_originating_account_id: nil,
        # Address of the ultimate originator of the payment order.
        ultimate_originating_party_address: nil,
        # Identifier of the ultimate originator of the payment order.
        ultimate_originating_party_identifier: nil,
        # Name of the ultimate originator of the payment order.
        ultimate_originating_party_name: nil,
        # Identifier of the ultimate funds recipient.
        ultimate_receiving_party_identifier: nil,
        # Name of the ultimate funds recipient.
        ultimate_receiving_party_name: nil,
        # Additional vendor specific fields for this payment. Data must be represented as
        # key-value pairs.
        vendor_attributes: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            amount: Integer,
            direction:
              ModernTreasury::PaymentOrderCreateParams::Direction::OrSymbol,
            originating_account_id: String,
            type: ModernTreasury::PaymentOrderType::OrSymbol,
            accounting: ModernTreasury::PaymentOrderCreateParams::Accounting,
            accounting_category_id: T.nilable(String),
            accounting_ledger_class_id: T.nilable(String),
            charge_bearer:
              T.nilable(
                ModernTreasury::PaymentOrderCreateParams::ChargeBearer::OrSymbol
              ),
            currency: ModernTreasury::Currency::OrSymbol,
            description: T.nilable(String),
            documents:
              T::Array[ModernTreasury::PaymentOrderCreateParams::Document],
            effective_date: Date,
            end_to_end_id: T.nilable(String),
            expires_at: T.nilable(Time),
            external_id: T.nilable(String),
            fallback_type:
              ModernTreasury::PaymentOrderCreateParams::FallbackType::OrSymbol,
            foreign_exchange_contract: T.nilable(String),
            foreign_exchange_indicator:
              T.nilable(
                ModernTreasury::PaymentOrderCreateParams::ForeignExchangeIndicator::OrSymbol
              ),
            ledger_transaction: ModernTreasury::LedgerTransactionCreateRequest,
            ledger_transaction_id: String,
            line_items:
              T::Array[ModernTreasury::PaymentOrderCreateParams::LineItem],
            metadata: T::Hash[Symbol, String],
            nsf_protected: T::Boolean,
            originating_party_address:
              T.nilable(
                ModernTreasury::PaymentOrderCreateParams::OriginatingPartyAddress
              ),
            originating_party_name: T.nilable(String),
            originating_secondary_party_name: T.nilable(String),
            payment_request_id: String,
            priority:
              ModernTreasury::PaymentOrderCreateParams::Priority::OrSymbol,
            process_after: T.nilable(Time),
            purpose: T.nilable(String),
            receiving_account:
              ModernTreasury::PaymentOrderCreateParams::ReceivingAccount,
            receiving_account_id: String,
            reconciliation_status:
              ModernTreasury::PaymentOrderCreateParams::ReconciliationStatus::OrSymbol,
            remittance_information: T.nilable(String),
            send_remittance_advice: T.nilable(T::Boolean),
            statement_descriptor: T.nilable(String),
            subtype: T.nilable(ModernTreasury::PaymentOrderSubtype::OrSymbol),
            transaction_monitoring_enabled: T::Boolean,
            ultimate_originating_account_id: String,
            ultimate_originating_party_address:
              T.nilable(
                ModernTreasury::PaymentOrderCreateParams::UltimateOriginatingPartyAddress
              ),
            ultimate_originating_party_identifier: T.nilable(String),
            ultimate_originating_party_name: T.nilable(String),
            ultimate_receiving_party_identifier: T.nilable(String),
            ultimate_receiving_party_name: T.nilable(String),
            vendor_attributes: T::Hash[Symbol, T.anything],
            request_options: ModernTreasury::RequestOptions
          }
        )
      end
      def to_hash
      end

      # One of `credit`, `debit`. Describes the direction money is flowing in the
      # transaction. A `credit` moves money from your account to someone else's. A
      # `debit` pulls money from someone else's account to your own. Note that wire,
      # rtp, and check payments will always be `credit`.
      module Direction
        extend ModernTreasury::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, ModernTreasury::PaymentOrderCreateParams::Direction)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        CREDIT =
          T.let(
            :credit,
            ModernTreasury::PaymentOrderCreateParams::Direction::TaggedSymbol
          )
        DEBIT =
          T.let(
            :debit,
            ModernTreasury::PaymentOrderCreateParams::Direction::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              ModernTreasury::PaymentOrderCreateParams::Direction::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      class Accounting < ModernTreasury::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ModernTreasury::PaymentOrderCreateParams::Accounting,
              ModernTreasury::Internal::AnyHash
            )
          end

        # The ID of one of your accounting categories. Note that these will only be
        # accessible if your accounting system has been connected.
        sig { returns(T.nilable(String)) }
        attr_accessor :account_id

        # The ID of one of the class objects in your accounting system. Class objects
        # track segments of your business independent of client or project. Note that
        # these will only be accessible if your accounting system has been connected.
        sig { returns(T.nilable(String)) }
        attr_accessor :class_id

        sig do
          params(
            account_id: T.nilable(String),
            class_id: T.nilable(String)
          ).returns(T.attached_class)
        end
        def self.new(
          # The ID of one of your accounting categories. Note that these will only be
          # accessible if your accounting system has been connected.
          account_id: nil,
          # The ID of one of the class objects in your accounting system. Class objects
          # track segments of your business independent of client or project. Note that
          # these will only be accessible if your accounting system has been connected.
          class_id: nil
        )
        end

        sig do
          override.returns(
            { account_id: T.nilable(String), class_id: T.nilable(String) }
          )
        end
        def to_hash
        end
      end

      # The party that will pay the fees for the payment order. See
      # https://docs.moderntreasury.com/payments/docs/charge-bearer to understand the
      # differences between the options.
      module ChargeBearer
        extend ModernTreasury::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(
              Symbol,
              ModernTreasury::PaymentOrderCreateParams::ChargeBearer
            )
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        SHARED =
          T.let(
            :shared,
            ModernTreasury::PaymentOrderCreateParams::ChargeBearer::TaggedSymbol
          )
        SENDER =
          T.let(
            :sender,
            ModernTreasury::PaymentOrderCreateParams::ChargeBearer::TaggedSymbol
          )
        RECEIVER =
          T.let(
            :receiver,
            ModernTreasury::PaymentOrderCreateParams::ChargeBearer::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              ModernTreasury::PaymentOrderCreateParams::ChargeBearer::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      class Document < ModernTreasury::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ModernTreasury::PaymentOrderCreateParams::Document,
              ModernTreasury::Internal::AnyHash
            )
          end

        sig { returns(ModernTreasury::Internal::FileInput) }
        attr_accessor :file

        # A category given to the document, can be `null`.
        sig { returns(T.nilable(String)) }
        attr_reader :document_type

        sig { params(document_type: String).void }
        attr_writer :document_type

        # The unique identifier for the associated object.
        sig { returns(T.nilable(String)) }
        attr_reader :documentable_id

        sig { params(documentable_id: String).void }
        attr_writer :documentable_id

        sig do
          returns(
            T.nilable(
              ModernTreasury::PaymentOrderCreateParams::Document::DocumentableType::OrSymbol
            )
          )
        end
        attr_reader :documentable_type

        sig do
          params(
            documentable_type:
              ModernTreasury::PaymentOrderCreateParams::Document::DocumentableType::OrSymbol
          ).void
        end
        attr_writer :documentable_type

        sig do
          params(
            file: ModernTreasury::Internal::FileInput,
            document_type: String,
            documentable_id: String,
            documentable_type:
              ModernTreasury::PaymentOrderCreateParams::Document::DocumentableType::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          file:,
          # A category given to the document, can be `null`.
          document_type: nil,
          # The unique identifier for the associated object.
          documentable_id: nil,
          documentable_type: nil
        )
        end

        sig do
          override.returns(
            {
              file: ModernTreasury::Internal::FileInput,
              document_type: String,
              documentable_id: String,
              documentable_type:
                ModernTreasury::PaymentOrderCreateParams::Document::DocumentableType::OrSymbol
            }
          )
        end
        def to_hash
        end

        module DocumentableType
          extend ModernTreasury::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                ModernTreasury::PaymentOrderCreateParams::Document::DocumentableType
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CONNECTION =
            T.let(
              :connection,
              ModernTreasury::PaymentOrderCreateParams::Document::DocumentableType::TaggedSymbol
            )
          COUNTERPARTY =
            T.let(
              :counterparty,
              ModernTreasury::PaymentOrderCreateParams::Document::DocumentableType::TaggedSymbol
            )
          EXPECTED_PAYMENT =
            T.let(
              :expected_payment,
              ModernTreasury::PaymentOrderCreateParams::Document::DocumentableType::TaggedSymbol
            )
          IDENTIFICATION =
            T.let(
              :identification,
              ModernTreasury::PaymentOrderCreateParams::Document::DocumentableType::TaggedSymbol
            )
          INCOMING_PAYMENT_DETAIL =
            T.let(
              :incoming_payment_detail,
              ModernTreasury::PaymentOrderCreateParams::Document::DocumentableType::TaggedSymbol
            )
          INTERNAL_ACCOUNT =
            T.let(
              :internal_account,
              ModernTreasury::PaymentOrderCreateParams::Document::DocumentableType::TaggedSymbol
            )
          LEGAL_ENTITY =
            T.let(
              :legal_entity,
              ModernTreasury::PaymentOrderCreateParams::Document::DocumentableType::TaggedSymbol
            )
          PAYMENT_ORDER =
            T.let(
              :payment_order,
              ModernTreasury::PaymentOrderCreateParams::Document::DocumentableType::TaggedSymbol
            )
          RETURN =
            T.let(
              :return,
              ModernTreasury::PaymentOrderCreateParams::Document::DocumentableType::TaggedSymbol
            )
          TRANSACTION =
            T.let(
              :transaction,
              ModernTreasury::PaymentOrderCreateParams::Document::DocumentableType::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                ModernTreasury::PaymentOrderCreateParams::Document::DocumentableType::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end
      end

      # A payment type to fallback to if the original type is not valid for the
      # receiving account. Currently, this only supports falling back from RTP to ACH
      # (type=rtp and fallback_type=ach)
      module FallbackType
        extend ModernTreasury::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(
              Symbol,
              ModernTreasury::PaymentOrderCreateParams::FallbackType
            )
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        ACH =
          T.let(
            :ach,
            ModernTreasury::PaymentOrderCreateParams::FallbackType::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              ModernTreasury::PaymentOrderCreateParams::FallbackType::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      # Indicates the type of FX transfer to initiate, can be either
      # `variable_to_fixed`, `fixed_to_variable`, or `null` if the payment order
      # currency matches the originating account currency.
      module ForeignExchangeIndicator
        extend ModernTreasury::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(
              Symbol,
              ModernTreasury::PaymentOrderCreateParams::ForeignExchangeIndicator
            )
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        FIXED_TO_VARIABLE =
          T.let(
            :fixed_to_variable,
            ModernTreasury::PaymentOrderCreateParams::ForeignExchangeIndicator::TaggedSymbol
          )
        VARIABLE_TO_FIXED =
          T.let(
            :variable_to_fixed,
            ModernTreasury::PaymentOrderCreateParams::ForeignExchangeIndicator::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              ModernTreasury::PaymentOrderCreateParams::ForeignExchangeIndicator::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      class LineItem < ModernTreasury::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ModernTreasury::PaymentOrderCreateParams::LineItem,
              ModernTreasury::Internal::AnyHash
            )
          end

        # Value in specified currency's smallest unit. e.g. $10 would be represented
        # as 1000.
        sig { returns(Integer) }
        attr_accessor :amount

        # The ID of one of your accounting categories. Note that these will only be
        # accessible if your accounting system has been connected.
        sig { returns(T.nilable(String)) }
        attr_accessor :accounting_category_id

        # A free-form description of the line item.
        sig { returns(T.nilable(String)) }
        attr_accessor :description

        # Additional data represented as key-value pairs. Both the key and value must be
        # strings.
        sig { returns(T.nilable(T::Hash[Symbol, String])) }
        attr_reader :metadata

        sig { params(metadata: T::Hash[Symbol, String]).void }
        attr_writer :metadata

        sig do
          params(
            amount: Integer,
            accounting_category_id: T.nilable(String),
            description: T.nilable(String),
            metadata: T::Hash[Symbol, String]
          ).returns(T.attached_class)
        end
        def self.new(
          # Value in specified currency's smallest unit. e.g. $10 would be represented
          # as 1000.
          amount:,
          # The ID of one of your accounting categories. Note that these will only be
          # accessible if your accounting system has been connected.
          accounting_category_id: nil,
          # A free-form description of the line item.
          description: nil,
          # Additional data represented as key-value pairs. Both the key and value must be
          # strings.
          metadata: nil
        )
        end

        sig do
          override.returns(
            {
              amount: Integer,
              accounting_category_id: T.nilable(String),
              description: T.nilable(String),
              metadata: T::Hash[Symbol, String]
            }
          )
        end
        def to_hash
        end
      end

      class OriginatingPartyAddress < ModernTreasury::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ModernTreasury::PaymentOrderCreateParams::OriginatingPartyAddress,
              ModernTreasury::Internal::AnyHash
            )
          end

        # Country code conforms to [ISO 3166-1 alpha-2]
        sig { returns(T.nilable(String)) }
        attr_accessor :country

        sig { returns(T.nilable(String)) }
        attr_accessor :line1

        sig { returns(T.nilable(String)) }
        attr_accessor :line2

        # Locality or City. Use the full city name rather than an abbreviation (e.g. San
        # Francisco).
        sig { returns(T.nilable(String)) }
        attr_accessor :locality

        # The postal code of the address.
        sig { returns(T.nilable(String)) }
        attr_accessor :postal_code

        # Region or State. This field is free-form; for US states, we recommend a
        # two-letter code (e.g. CA). Full state names are also accepted.
        sig { returns(T.nilable(String)) }
        attr_accessor :region

        # If present, this address will override the default originating party address
        # used on the payment order. This works across all payment types.
        sig do
          params(
            country: T.nilable(String),
            line1: T.nilable(String),
            line2: T.nilable(String),
            locality: T.nilable(String),
            postal_code: T.nilable(String),
            region: T.nilable(String)
          ).returns(T.attached_class)
        end
        def self.new(
          # Country code conforms to [ISO 3166-1 alpha-2]
          country: nil,
          line1: nil,
          line2: nil,
          # Locality or City. Use the full city name rather than an abbreviation (e.g. San
          # Francisco).
          locality: nil,
          # The postal code of the address.
          postal_code: nil,
          # Region or State. This field is free-form; for US states, we recommend a
          # two-letter code (e.g. CA). Full state names are also accepted.
          region: nil
        )
        end

        sig do
          override.returns(
            {
              country: T.nilable(String),
              line1: T.nilable(String),
              line2: T.nilable(String),
              locality: T.nilable(String),
              postal_code: T.nilable(String),
              region: T.nilable(String)
            }
          )
        end
        def to_hash
        end
      end

      # Either `normal` or `high`. For ACH and EFT payments, `high` represents a
      # same-day ACH or EFT transfer, respectively. For check payments, `high` can mean
      # an overnight check rather than standard mail.
      module Priority
        extend ModernTreasury::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(Symbol, ModernTreasury::PaymentOrderCreateParams::Priority)
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        HIGH =
          T.let(
            :high,
            ModernTreasury::PaymentOrderCreateParams::Priority::TaggedSymbol
          )
        NORMAL =
          T.let(
            :normal,
            ModernTreasury::PaymentOrderCreateParams::Priority::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              ModernTreasury::PaymentOrderCreateParams::Priority::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      class ReceivingAccount < ModernTreasury::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ModernTreasury::PaymentOrderCreateParams::ReceivingAccount,
              ModernTreasury::Internal::AnyHash
            )
          end

        sig do
          returns(
            T.nilable(
              T::Array[
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::AccountDetail
              ]
            )
          )
        end
        attr_reader :account_details

        sig do
          params(
            account_details:
              T::Array[
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::AccountDetail::OrHash
              ]
          ).void
        end
        attr_writer :account_details

        # Can be `checking`, `savings` or `other`.
        sig do
          returns(T.nilable(ModernTreasury::ExternalAccountType::OrSymbol))
        end
        attr_reader :account_type

        sig do
          params(
            account_type: ModernTreasury::ExternalAccountType::OrSymbol
          ).void
        end
        attr_writer :account_type

        sig do
          returns(
            T.nilable(T::Array[ModernTreasury::ContactDetailCreateRequest])
          )
        end
        attr_reader :contact_details

        sig do
          params(
            contact_details:
              T::Array[ModernTreasury::ContactDetailCreateRequest::OrHash]
          ).void
        end
        attr_writer :contact_details

        sig { returns(T.nilable(String)) }
        attr_accessor :counterparty_id

        # An optional user-defined 180 character unique identifier.
        sig { returns(T.nilable(String)) }
        attr_accessor :external_id

        # Specifies a ledger account object that will be created with the external
        # account. The resulting ledger account is linked to the external account for
        # auto-ledgering Payment objects. See
        # https://docs.moderntreasury.com/docs/linking-to-other-modern-treasury-objects
        # for more details.
        sig { returns(T.nilable(ModernTreasury::LedgerAccountCreateRequest)) }
        attr_reader :ledger_account

        sig do
          params(
            ledger_account: ModernTreasury::LedgerAccountCreateRequest::OrHash
          ).void
        end
        attr_writer :ledger_account

        # Additional data represented as key-value pairs. Both the key and value must be
        # strings.
        sig { returns(T.nilable(T::Hash[Symbol, String])) }
        attr_reader :metadata

        sig { params(metadata: T::Hash[Symbol, String]).void }
        attr_writer :metadata

        # A nickname for the external account. This is only for internal usage and won't
        # affect any payments
        sig { returns(T.nilable(String)) }
        attr_accessor :name

        # Required if receiving wire payments.
        sig { returns(T.nilable(ModernTreasury::AddressRequest)) }
        attr_reader :party_address

        sig do
          params(party_address: ModernTreasury::AddressRequest::OrHash).void
        end
        attr_writer :party_address

        sig { returns(T.nilable(String)) }
        attr_reader :party_identifier

        sig { params(party_identifier: String).void }
        attr_writer :party_identifier

        # If this value isn't provided, it will be inherited from the counterparty's name.
        sig { returns(T.nilable(String)) }
        attr_reader :party_name

        sig { params(party_name: String).void }
        attr_writer :party_name

        # Either `individual` or `business`.
        sig do
          returns(
            T.nilable(
              ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::PartyType::OrSymbol
            )
          )
        end
        attr_accessor :party_type

        # If you've enabled the Modern Treasury + Plaid integration in your Plaid account,
        # you can pass the processor token in this field.
        sig { returns(T.nilable(String)) }
        attr_reader :plaid_processor_token

        sig { params(plaid_processor_token: String).void }
        attr_writer :plaid_processor_token

        sig do
          returns(
            T.nilable(
              T::Array[
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail
              ]
            )
          )
        end
        attr_reader :routing_details

        sig do
          params(
            routing_details:
              T::Array[
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::OrHash
              ]
          ).void
        end
        attr_writer :routing_details

        # Either `receiving_account` or `receiving_account_id` must be present. When using
        # `receiving_account_id`, you may pass the id of an external account or an
        # internal account.
        sig do
          params(
            account_details:
              T::Array[
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::AccountDetail::OrHash
              ],
            account_type: ModernTreasury::ExternalAccountType::OrSymbol,
            contact_details:
              T::Array[ModernTreasury::ContactDetailCreateRequest::OrHash],
            counterparty_id: T.nilable(String),
            external_id: T.nilable(String),
            ledger_account: ModernTreasury::LedgerAccountCreateRequest::OrHash,
            metadata: T::Hash[Symbol, String],
            name: T.nilable(String),
            party_address: ModernTreasury::AddressRequest::OrHash,
            party_identifier: String,
            party_name: String,
            party_type:
              T.nilable(
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::PartyType::OrSymbol
              ),
            plaid_processor_token: String,
            routing_details:
              T::Array[
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::OrHash
              ]
          ).returns(T.attached_class)
        end
        def self.new(
          account_details: nil,
          # Can be `checking`, `savings` or `other`.
          account_type: nil,
          contact_details: nil,
          counterparty_id: nil,
          # An optional user-defined 180 character unique identifier.
          external_id: nil,
          # Specifies a ledger account object that will be created with the external
          # account. The resulting ledger account is linked to the external account for
          # auto-ledgering Payment objects. See
          # https://docs.moderntreasury.com/docs/linking-to-other-modern-treasury-objects
          # for more details.
          ledger_account: nil,
          # Additional data represented as key-value pairs. Both the key and value must be
          # strings.
          metadata: nil,
          # A nickname for the external account. This is only for internal usage and won't
          # affect any payments
          name: nil,
          # Required if receiving wire payments.
          party_address: nil,
          party_identifier: nil,
          # If this value isn't provided, it will be inherited from the counterparty's name.
          party_name: nil,
          # Either `individual` or `business`.
          party_type: nil,
          # If you've enabled the Modern Treasury + Plaid integration in your Plaid account,
          # you can pass the processor token in this field.
          plaid_processor_token: nil,
          routing_details: nil
        )
        end

        sig do
          override.returns(
            {
              account_details:
                T::Array[
                  ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::AccountDetail
                ],
              account_type: ModernTreasury::ExternalAccountType::OrSymbol,
              contact_details:
                T::Array[ModernTreasury::ContactDetailCreateRequest],
              counterparty_id: T.nilable(String),
              external_id: T.nilable(String),
              ledger_account: ModernTreasury::LedgerAccountCreateRequest,
              metadata: T::Hash[Symbol, String],
              name: T.nilable(String),
              party_address: ModernTreasury::AddressRequest,
              party_identifier: String,
              party_name: String,
              party_type:
                T.nilable(
                  ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::PartyType::OrSymbol
                ),
              plaid_processor_token: String,
              routing_details:
                T::Array[
                  ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail
                ]
            }
          )
        end
        def to_hash
        end

        class AccountDetail < ModernTreasury::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::AccountDetail,
                ModernTreasury::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :account_number

          sig do
            returns(
              T.nilable(
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::AccountDetail::AccountNumberType::OrSymbol
              )
            )
          end
          attr_reader :account_number_type

          sig do
            params(
              account_number_type:
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::AccountDetail::AccountNumberType::OrSymbol
            ).void
          end
          attr_writer :account_number_type

          sig do
            params(
              account_number: String,
              account_number_type:
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::AccountDetail::AccountNumberType::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(account_number:, account_number_type: nil)
          end

          sig do
            override.returns(
              {
                account_number: String,
                account_number_type:
                  ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::AccountDetail::AccountNumberType::OrSymbol
              }
            )
          end
          def to_hash
          end

          module AccountNumberType
            extend ModernTreasury::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::AccountDetail::AccountNumberType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ARBITRUM_ADDRESS =
              T.let(
                :arbitrum_address,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::AccountDetail::AccountNumberType::TaggedSymbol
              )
            AU_NUMBER =
              T.let(
                :au_number,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::AccountDetail::AccountNumberType::TaggedSymbol
              )
            AVALANCHE_ADDRESS =
              T.let(
                :avalanche_address,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::AccountDetail::AccountNumberType::TaggedSymbol
              )
            BASE_ADDRESS =
              T.let(
                :base_address,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::AccountDetail::AccountNumberType::TaggedSymbol
              )
            CARD_TOKEN =
              T.let(
                :card_token,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::AccountDetail::AccountNumberType::TaggedSymbol
              )
            CLABE =
              T.let(
                :clabe,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::AccountDetail::AccountNumberType::TaggedSymbol
              )
            ETHEREUM_ADDRESS =
              T.let(
                :ethereum_address,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::AccountDetail::AccountNumberType::TaggedSymbol
              )
            HK_NUMBER =
              T.let(
                :hk_number,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::AccountDetail::AccountNumberType::TaggedSymbol
              )
            IBAN =
              T.let(
                :iban,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::AccountDetail::AccountNumberType::TaggedSymbol
              )
            ID_NUMBER =
              T.let(
                :id_number,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::AccountDetail::AccountNumberType::TaggedSymbol
              )
            NZ_NUMBER =
              T.let(
                :nz_number,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::AccountDetail::AccountNumberType::TaggedSymbol
              )
            OTHER =
              T.let(
                :other,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::AccountDetail::AccountNumberType::TaggedSymbol
              )
            POLYGON_ADDRESS =
              T.let(
                :polygon_address,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::AccountDetail::AccountNumberType::TaggedSymbol
              )
            SG_NUMBER =
              T.let(
                :sg_number,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::AccountDetail::AccountNumberType::TaggedSymbol
              )
            SOLANA_ADDRESS =
              T.let(
                :solana_address,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::AccountDetail::AccountNumberType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::AccountDetail::AccountNumberType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        # Either `individual` or `business`.
        module PartyType
          extend ModernTreasury::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(
                Symbol,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::PartyType
              )
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          BUSINESS =
            T.let(
              :business,
              ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::PartyType::TaggedSymbol
            )
          INDIVIDUAL =
            T.let(
              :individual,
              ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::PartyType::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::PartyType::TaggedSymbol
              ]
            )
          end
          def self.values
          end
        end

        class RoutingDetail < ModernTreasury::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail,
                ModernTreasury::Internal::AnyHash
              )
            end

          sig { returns(String) }
          attr_accessor :routing_number

          sig do
            returns(
              ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::RoutingNumberType::OrSymbol
            )
          end
          attr_accessor :routing_number_type

          sig do
            returns(
              T.nilable(
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::PaymentType::OrSymbol
              )
            )
          end
          attr_reader :payment_type

          sig do
            params(
              payment_type:
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::PaymentType::OrSymbol
            ).void
          end
          attr_writer :payment_type

          sig do
            params(
              routing_number: String,
              routing_number_type:
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::RoutingNumberType::OrSymbol,
              payment_type:
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::PaymentType::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(routing_number:, routing_number_type:, payment_type: nil)
          end

          sig do
            override.returns(
              {
                routing_number: String,
                routing_number_type:
                  ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::RoutingNumberType::OrSymbol,
                payment_type:
                  ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::PaymentType::OrSymbol
              }
            )
          end
          def to_hash
          end

          module RoutingNumberType
            extend ModernTreasury::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::RoutingNumberType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ABA =
              T.let(
                :aba,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::RoutingNumberType::TaggedSymbol
              )
            AU_BSB =
              T.let(
                :au_bsb,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::RoutingNumberType::TaggedSymbol
              )
            BR_CODIGO =
              T.let(
                :br_codigo,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::RoutingNumberType::TaggedSymbol
              )
            CA_CPA =
              T.let(
                :ca_cpa,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::RoutingNumberType::TaggedSymbol
              )
            CHIPS =
              T.let(
                :chips,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::RoutingNumberType::TaggedSymbol
              )
            CNAPS =
              T.let(
                :cnaps,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::RoutingNumberType::TaggedSymbol
              )
            DK_INTERBANK_CLEARING_CODE =
              T.let(
                :dk_interbank_clearing_code,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::RoutingNumberType::TaggedSymbol
              )
            GB_SORT_CODE =
              T.let(
                :gb_sort_code,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::RoutingNumberType::TaggedSymbol
              )
            HK_INTERBANK_CLEARING_CODE =
              T.let(
                :hk_interbank_clearing_code,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::RoutingNumberType::TaggedSymbol
              )
            IL_BANK_CODE =
              T.let(
                :il_bank_code,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::RoutingNumberType::TaggedSymbol
              )
            IN_IFSC =
              T.let(
                :in_ifsc,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::RoutingNumberType::TaggedSymbol
              )
            JP_ZENGIN_CODE =
              T.let(
                :jp_zengin_code,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::RoutingNumberType::TaggedSymbol
              )
            MY_BRANCH_CODE =
              T.let(
                :my_branch_code,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::RoutingNumberType::TaggedSymbol
              )
            MX_BANK_IDENTIFIER =
              T.let(
                :mx_bank_identifier,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::RoutingNumberType::TaggedSymbol
              )
            NZ_NATIONAL_CLEARING_CODE =
              T.let(
                :nz_national_clearing_code,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::RoutingNumberType::TaggedSymbol
              )
            PL_NATIONAL_CLEARING_CODE =
              T.let(
                :pl_national_clearing_code,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::RoutingNumberType::TaggedSymbol
              )
            SE_BANKGIRO_CLEARING_CODE =
              T.let(
                :se_bankgiro_clearing_code,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::RoutingNumberType::TaggedSymbol
              )
            SG_INTERBANK_CLEARING_CODE =
              T.let(
                :sg_interbank_clearing_code,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::RoutingNumberType::TaggedSymbol
              )
            SWIFT =
              T.let(
                :swift,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::RoutingNumberType::TaggedSymbol
              )
            VASP =
              T.let(
                :vasp,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::RoutingNumberType::TaggedSymbol
              )
            ZA_NATIONAL_CLEARING_CODE =
              T.let(
                :za_national_clearing_code,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::RoutingNumberType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::RoutingNumberType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          module PaymentType
            extend ModernTreasury::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(
                  Symbol,
                  ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::PaymentType
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            ACH =
              T.let(
                :ach,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::PaymentType::TaggedSymbol
              )
            AU_BECS =
              T.let(
                :au_becs,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::PaymentType::TaggedSymbol
              )
            BACS =
              T.let(
                :bacs,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::PaymentType::TaggedSymbol
              )
            BOOK =
              T.let(
                :book,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::PaymentType::TaggedSymbol
              )
            CARD =
              T.let(
                :card,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::PaymentType::TaggedSymbol
              )
            CHATS =
              T.let(
                :chats,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::PaymentType::TaggedSymbol
              )
            CHECK =
              T.let(
                :check,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::PaymentType::TaggedSymbol
              )
            CROSS_BORDER =
              T.let(
                :cross_border,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::PaymentType::TaggedSymbol
              )
            DK_NETS =
              T.let(
                :dk_nets,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::PaymentType::TaggedSymbol
              )
            EFT =
              T.let(
                :eft,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::PaymentType::TaggedSymbol
              )
            GB_FPS =
              T.let(
                :gb_fps,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::PaymentType::TaggedSymbol
              )
            MASAV =
              T.let(
                :masav,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::PaymentType::TaggedSymbol
              )
            MX_CCEN =
              T.let(
                :mx_ccen,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::PaymentType::TaggedSymbol
              )
            NEFT =
              T.let(
                :neft,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::PaymentType::TaggedSymbol
              )
            NICS =
              T.let(
                :nics,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::PaymentType::TaggedSymbol
              )
            NZ_BECS =
              T.let(
                :nz_becs,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::PaymentType::TaggedSymbol
              )
            PL_ELIXIR =
              T.let(
                :pl_elixir,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::PaymentType::TaggedSymbol
              )
            RTP =
              T.let(
                :rtp,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::PaymentType::TaggedSymbol
              )
            SE_BANKGIROT =
              T.let(
                :se_bankgirot,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::PaymentType::TaggedSymbol
              )
            SEPA =
              T.let(
                :sepa,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::PaymentType::TaggedSymbol
              )
            SG_GIRO =
              T.let(
                :sg_giro,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::PaymentType::TaggedSymbol
              )
            SIC =
              T.let(
                :sic,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::PaymentType::TaggedSymbol
              )
            STABLECOIN =
              T.let(
                :stablecoin,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::PaymentType::TaggedSymbol
              )
            WIRE =
              T.let(
                :wire,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::PaymentType::TaggedSymbol
              )
            ZENGIN =
              T.let(
                :zengin,
                ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::PaymentType::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  ModernTreasury::PaymentOrderCreateParams::ReceivingAccount::RoutingDetail::PaymentType::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end
      end

      # One of `unreconciled`, `tentatively_reconciled` or `reconciled`.
      module ReconciliationStatus
        extend ModernTreasury::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias do
            T.all(
              Symbol,
              ModernTreasury::PaymentOrderCreateParams::ReconciliationStatus
            )
          end
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        UNRECONCILED =
          T.let(
            :unreconciled,
            ModernTreasury::PaymentOrderCreateParams::ReconciliationStatus::TaggedSymbol
          )
        TENTATIVELY_RECONCILED =
          T.let(
            :tentatively_reconciled,
            ModernTreasury::PaymentOrderCreateParams::ReconciliationStatus::TaggedSymbol
          )
        RECONCILED =
          T.let(
            :reconciled,
            ModernTreasury::PaymentOrderCreateParams::ReconciliationStatus::TaggedSymbol
          )

        sig do
          override.returns(
            T::Array[
              ModernTreasury::PaymentOrderCreateParams::ReconciliationStatus::TaggedSymbol
            ]
          )
        end
        def self.values
        end
      end

      class UltimateOriginatingPartyAddress < ModernTreasury::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              ModernTreasury::PaymentOrderCreateParams::UltimateOriginatingPartyAddress,
              ModernTreasury::Internal::AnyHash
            )
          end

        # Country code conforms to [ISO 3166-1 alpha-2]
        sig { returns(T.nilable(String)) }
        attr_reader :country

        sig { params(country: String).void }
        attr_writer :country

        sig { returns(T.nilable(String)) }
        attr_reader :line1

        sig { params(line1: String).void }
        attr_writer :line1

        sig { returns(T.nilable(String)) }
        attr_reader :line2

        sig { params(line2: String).void }
        attr_writer :line2

        # Locality or City. Use the full city name rather than an abbreviation (e.g. San
        # Francisco).
        sig { returns(T.nilable(String)) }
        attr_reader :locality

        sig { params(locality: String).void }
        attr_writer :locality

        # The postal code of the address.
        sig { returns(T.nilable(String)) }
        attr_reader :postal_code

        sig { params(postal_code: String).void }
        attr_writer :postal_code

        # Region or State. This field is free-form; for US states, we recommend a
        # two-letter code (e.g. CA). Full state names are also accepted.
        sig { returns(T.nilable(String)) }
        attr_reader :region

        sig { params(region: String).void }
        attr_writer :region

        # Address of the ultimate originator of the payment order.
        sig do
          params(
            country: String,
            line1: String,
            line2: String,
            locality: String,
            postal_code: String,
            region: String
          ).returns(T.attached_class)
        end
        def self.new(
          # Country code conforms to [ISO 3166-1 alpha-2]
          country: nil,
          line1: nil,
          line2: nil,
          # Locality or City. Use the full city name rather than an abbreviation (e.g. San
          # Francisco).
          locality: nil,
          # The postal code of the address.
          postal_code: nil,
          # Region or State. This field is free-form; for US states, we recommend a
          # two-letter code (e.g. CA). Full state names are also accepted.
          region: nil
        )
        end

        sig do
          override.returns(
            {
              country: String,
              line1: String,
              line2: String,
              locality: String,
              postal_code: String,
              region: String
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
