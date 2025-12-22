Feature: Credit Card Collection Lifecycle Management with Secure Card Identification
  As a credit card collection system
  I need to manage the complete collection lifecycle from due reminders through legal action
  So that cardholders are properly notified while maintaining PCI-DSS compliance by displaying only last 4 digits

  Background:
    Given the collection notification system is operational
    And PCI-DSS security controls are active
    And all notification templates are configured
    And the system date can be controlled for testing purposes

  # Positive Test Scenarios - Collection Lifecycle Stages

  @positive @critical @e2e
  Scenario Outline: Automated due reminder notification sent before payment due date
    Given a cardholder account exists with credit card ending in "<last_4_digits>"
    And the credit card has an upcoming payment due date of "<due_date>"
    And the outstanding balance is "<balance>"
    And the cardholder has valid contact information on file
    And the system date is set to "<reminder_date>"
    When the automated due reminder batch job is triggered
    Then a due reminder notification should be generated
    And the notification should contain only the last 4 digits "<last_4_digits>"
    And the notification should include the due date "<due_date>"
    And the notification should include the outstanding balance "<balance>"
    And the notification should NOT contain the full credit card number
    And the notification should be sent via configured channels
    And the delivery status should be logged as "Sent" with timestamp
    And the notification should include actionable payment instructions

    Examples:
      | last_4_digits | due_date   | balance    | reminder_date |
      | 1234          | 2024-02-15 | $1,250.00  | 2024-02-12    |
      | 5678          | 2024-03-01 | $850.50    | 2024-02-26    |
      | 9012          | 2024-03-15 | $2,100.75  | 2024-03-12    |

  @positive @critical @e2e
  Scenario Outline: Overdue balance alert sent on first day past due
    Given a cardholder account exists with credit card ending in "<last_4_digits>"
    And the payment due date "<due_date>" has passed without payment
    And the overdue amount is "<overdue_amount>"
    And the late fee policy is configured as "<late_fee>"
    And the system date is set to "<alert_date>"
    When the overdue account identification batch process runs
    And the overdue balance alert notification job is triggered
    Then an overdue alert should be generated for card ending in "<last_4_digits>"
    And the alert should include the overdue amount "<overdue_amount>"
    And the alert should include the late fee "<late_fee>"
    And the total amount due should be "<total_due>"
    And the alert should include consequences of non-payment
    And the alert should display only last 4 digits "<last_4_digits>"
    And payment methods and instructions should be clearly provided
    And the alert should be delivered via all configured channels
    And the account status should be updated to "Overdue - Day 1"

    Examples:
      | last_4_digits | due_date   | overdue_amount | late_fee | total_due | alert_date |
      | 5678          | 2024-02-15 | $2,500.00      | $35.00   | $2,535.00 | 2024-02-16 |
      | 3456          | 2024-03-01 | $1,750.00      | $35.00   | $1,785.00 | 2024-03-02 |
      | 7890          | 2024-03-10 | $3,200.00      | $35.00   | $3,235.00 | 2024-03-11 |

  @positive @critical @e2e
  Scenario Outline: Formal collection notification for significantly delinquent accounts
    Given a cardholder account exists with credit card ending in "<last_4_digits>"
    And the account is "<days_overdue>" days past due date
    And the original overdue amount is "<principal>"
    And accumulated late fees are "<late_fees>"
    And interest charges are "<interest>"
    And the system date is set to "<notification_date>"
    When the collection notification escalation process is triggered
    Then a formal collection notification should be generated
    And the notification should include only last 4 digits "<last_4_digits>"
    And the detailed breakdown should show principal "<principal>"
    And the detailed breakdown should show late fees "<late_fees>"
    And the detailed breakdown should show interest "<interest>"
    And the total amount owed should be "<total_owed>"
    And formal collection language should be included
    And escalation consequences should be clearly stated
    And a payment deadline should be specified
    And the notification should be sent via certified mail and electronic channels
    And the account status should be updated to "In Collection - Formal Notice Sent"

    Examples:
      | last_4_digits | days_overdue | principal  | late_fees | interest | total_owed | notification_date |
      | 9012          | 60           | $3,750.00  | $105.00   | $187.50  | $4,042.50  | 2024-03-02        |
      | 2468          | 75           | $5,200.00  | $140.00   | $260.00  | $5,600.00  | 2024-03-20        |
      | 1357          | 90           | $2,800.00  | $175.00   | $140.00  | $3,115.00  | 2024-04-05        |

  @positive @high @e2e
  Scenario Outline: Payment plan proposal with structured repayment options
    Given a cardholder account exists with credit card ending in "<last_4_digits>"
    And the account is "<days_overdue>" days overdue
    And the total overdue amount is "<overdue_amount>"
    And the cardholder qualifies for payment plan based on account history
    And the standard interest rate is "<standard_rate>"
    And the reduced payment plan interest rate is "<reduced_rate>"
    When the payment plan proposal is generated
    Then the proposal should include only last 4 digits "<last_4_digits>"
    And a 3-month plan option should show "<monthly_3m>" per month
    And a 6-month plan option should show "<monthly_6m>" per month
    And a 12-month plan option should show "<monthly_12m>" per month
    And the reduced interest rate "<reduced_rate>" should be highlighted
    And payment schedule with specific due dates should be included
    And terms and conditions should be clearly stated
    And acceptance mechanism should be provided
    And the proposal should be sent via email and postal mail
    And the account status should be updated to "Payment Plan Offered"

    Examples:
      | last_4_digits | days_overdue | overdue_amount | standard_rate | reduced_rate | monthly_3m | monthly_6m | monthly_12m |
      | 3456          | 45           | $5,000.00      | 18% APR       | 9% APR       | $1,704.17  | $863.33    | $439.58     |
      | 6789          | 50           | $3,500.00      | 18% APR       | 9% APR       | $1,192.92  | $604.33    | $307.70     |
      | 4321          | 55           | $7,000.00      | 18% APR       | 9% APR       | $2,385.83  | $1,208.67  | $615.42     |

  @positive @critical @e2e @security
  Scenario Outline: Collection agency referral with secure card identification
    Given a cardholder account exists with credit card ending in "<last_4_digits>"
    And the account is "<days_overdue>" days past due
    And the total amount owed is "<amount_owed>"
    And all previous collection attempts have failed
    And the collection agency partnership is established
    When the collection agency referral package is generated
    Then the referral should include only last 4 digits "<last_4_digits>"
    And the referral should include cardholder name and contact information
    And the referral should include amount owed "<amount_owed>"
    And the referral should include account history
    And the full credit card number should NOT be included in referral
    And the referral should be transmitted via secure encrypted channel
    And a notification should be sent to cardholder about collection agency involvement
    And the cardholder notification should include only last 4 digits "<last_4_digits>"
    And the account status should be updated to "External Collection - Referred"
    And the collection agency should confirm receipt of referral
    And internal collection activities should be suspended

    Examples:
      | last_4_digits | days_overdue | amount_owed |
      | 7890          | 120          | $6,500.00   |
      | 1111          | 135          | $4,800.00   |
      | 2222          | 150          | $8,200.00   |

  @positive @critical @e2e @security @compliance
  Scenario Outline: Legal action initiation with secure documentation
    Given a cardholder account exists with credit card ending in "<last_4_digits>"
    And the account is "<days_overdue>" days past due
    And the total amount owed is "<amount_owed>" including legal fees
    And all collection attempts have been exhausted
    And the legal department approval has been obtained
    And the account meets threshold for legal action
    When the legal action preparation workflow is initiated
    Then legal documentation package should be generated
    And all legal documents should include only last 4 digits "<last_4_digits>"
    And the complaint should include cardholder name and account details
    And the complaint should include amount owed "<amount_owed>"
    And the affidavit should include detailed account history
    And the full credit card number should NOT be in any legal document
    And a pre-litigation notice should be sent to cardholder
    And the pre-litigation notice should include only last 4 digits "<last_4_digits>"
    And legal documents should be filed with appropriate court
    And the account status should be updated to "Litigation - Filed"
    And all documentation should pass PCI-DSS compliance review

    Examples:
      | last_4_digits | days_overdue | amount_owed |
      | 2468          | 180          | $12,750.00  |
      | 3579          | 195          | $9,500.00   |
      | 4680          | 210          | $15,200.00  |

  @positive @high @state-transition
  Scenario Outline: Payment plan acceptance and account status update
    Given a cardholder account exists with credit card ending in "<last_4_digits>"
    And a payment plan proposal has been sent with "<term>" month term
    And the monthly payment amount is "<monthly_payment>"
    And the total amount owed is "<total_owed>"
    When the cardholder logs into payment portal
    And the cardholder accepts the payment plan terms and conditions
    And the cardholder sets up automatic payment method
    And the payment plan acceptance is submitted
    Then a confirmation message should display with card ending in "<last_4_digits>"
    And the account status should be updated to "Payment Plan - Active"
    And a payment schedule should be created with "<term>" payments
    And the first payment date should be scheduled
    And collection activities should be suspended
    And an acceptance notification should be sent to cardholder
    And the notification should include only last 4 digits "<last_4_digits>"
    And the full card number should NOT be displayed anywhere

    Examples:
      | last_4_digits | term | monthly_payment | total_owed |
      | 9999          | 6    | $850.00         | $5,100.00  |
      | 8888          | 12   | $440.00         | $5,280.00  |
      | 7777          | 3    | $1,700.00       | $5,100.00  |

  @positive @high @state-transition
  Scenario Outline: Payment received during collection process
    Given a cardholder account exists with credit card ending in "<last_4_digits>"
    And the account is in "Collection Agency - Active" status
    And the account is "<days_overdue>" days overdue
    And the total amount owed is "<amount_owed>"
    When a payment of "<payment_amount>" is processed for card ending in "<last_4_digits>"
    Then the payment should be successfully posted to account
    And the account balance should be updated to "<new_balance>"
    And the account status should change to "<new_status>"
    And the collection agency should be notified to cease activities
    And a payment confirmation should be sent to cardholder
    And the confirmation should include only last 4 digits "<last_4_digits>"
    And all scheduled collection notifications should be cancelled
    And positive payment information should be reported to credit bureaus
    And the account history should be updated with payment details

    Examples:
      | last_4_digits | days_overdue | amount_owed | payment_amount | new_balance | new_status                      |
      | 7777          | 90           | $3,500.00   | $3,500.00      | $0.00       | Paid in Full - Collection Resolved |
      | 6666          | 75           | $2,800.00   | $2,800.00      | $0.00       | Paid in Full - Collection Resolved |
      | 5555          | 105          | $4,200.00   | $2,100.00      | $2,100.00   | Partial Payment - Collection Active |

  @positive @critical @e2e @state-transition
  Scenario: Complete collection lifecycle from due reminder through legal action
    Given a new test account exists with credit card ending in "8888"
    And the initial balance is "$4,000.00"
    And the payment due date is "2024-01-15"
    When the system date is set to "2024-01-12"
    And the due reminder batch job is triggered
    Then a due reminder should be sent with card ending in "8888"
    When the system date is set to "2024-01-16"
    And the overdue alert batch job is triggered
    Then an overdue alert should be sent with card ending in "8888"
    And a late fee of "$35.00" should be applied
    When the system date is set to "2024-03-16"
    And the collection notification batch job is triggered
    Then a formal collection notice should be sent with card ending in "8888"
    When the system date is set to "2024-03-31"
    And the payment plan offer batch job is triggered
    Then a payment plan proposal should be sent with card ending in "8888"
    When the payment plan is rejected
    And the system date is set to "2024-05-15"
    And the collection agency referral batch job is triggered
    Then the account should be referred to collection agency with card ending in "8888"
    When the system date is set to "2024-07-14"
    And the legal action batch job is triggered
    Then legal documentation should be prepared with card ending in "8888"
    And the full card number should NEVER appear in any communication
    And the account status should progress through all stages correctly
    And all notifications should be logged with timestamps
    And a complete audit trail should be available
    And no PCI-DSS violations should occur throughout entire lifecycle

  # Security Test Scenarios

  @security @critical @compliance
  Scenario Outline: Full credit card number exposure prevention across all communications
    Given multiple test accounts exist at various collection stages
    And test card ending in "<last_4_digits>" has full number "<full_card_number>"
    And the account is at collection stage "<collection_stage>"
    When a "<notification_type>" notification is generated for card ending in "<last_4_digits>"
    Then the notification content should be scanned for full card number
    And the notification should display only last 4 digits "<last_4_digits>"
    And the full card number "<full_card_number>" should NOT be found
    And the email source code should contain only masked numbers
    And SMS messages should display only last 4 digits
    And postal documents should show only last 4 digits
    And the customer portal should mask all but last 4 digits
    And database logs should show only encrypted or masked values
    And PCI-DSS compliance scan should return PASS with no violations

    Examples:
      | last_4_digits | full_card_number    | collection_stage      | notification_type        |
      | 1111          | 4532-1111-1111-1111 | Due Reminder          | Due Reminder             |
      | 2222          | 5425-2222-2222-2222 | Overdue               | Overdue Alert            |
      | 3333          | 3782-3333-3333-3333 | Formal Collection     | Collection Notification  |
      | 4444          | 6011-4444-4444-4444 | Payment Plan Offered  | Payment Plan Proposal    |
      | 5555          | 3714-5555-5555-5555 | Collection Agency     | Agency Referral          |
      | 6666          | 4532-6666-6666-6666 | Legal Action          | Legal Documentation      |

  @security @negative @critical
  Scenario Outline: Unauthorized access to full card number blocked and logged
    Given a cardholder account exists with card ending in "<last_4_digits>"
    And the full card number is "<full_card_number>"
    And the account is in collection status
    And a user with "<user_role>" role is logged in
    When the user attempts to view full credit card number through UI
    And the user attempts to export account data including card details
    And the user attempts API call to retrieve full card number
    And the user attempts to modify notification template to include full card number field
    Then all attempts should be blocked before data access
    And the UI should display only last 4 digits "<last_4_digits>"
    And the export should include only masked card number
    And the API call should return error "Unauthorized - insufficient permissions to access full PAN"
    And the template modification should be blocked
    And all unauthorized attempts should be logged with timestamps and user ID
    And a security alert should be triggered
    And the full card number "<full_card_number>" should remain encrypted and inaccessible

    Examples:
      | last_4_digits | full_card_number    | user_role         |
      | 6789          | 4532-6789-6789-6789 | Collection Staff  |
      | 1234          | 5425-1234-1234-1234 | Customer Service  |
      | 5678          | 3782-5678-5678-5678 | Collection Agent  |

  # Negative Test Scenarios

  @negative @high @security
  Scenario Outline: Notification not sent when card identification data is missing
    Given a test account exists with corrupted card data
    And the last 4 digits field is "<data_status>"
    And the account is "<days_overdue>" days overdue
    And the amount owed is "<amount_owed>"
    When an attempt is made to generate "<notification_type>" notification
    Then the system should detect missing card identification data
    And the notification generation should be aborted
    And an error should be logged with account identifier
    And no notification should be sent to cardholder via any channel
    And an alert should be sent to system administrators
    And the account should be flagged for data correction
    And the error message should state "Card identification missing - cannot generate notification"
    And the collection timeline should be paused until data is corrected

    Examples:
      | data_status | days_overdue | amount_owed | notification_type       |
      | NULL        | 15           | $1,500.00   | Overdue Alert           |
      | EMPTY       | 30           | $2,200.00   | Collection Notification |
      | CORRUPTED   | 60           | $3,800.00   | Payment Plan Proposal   |

  @negative @medium
  Scenario Outline: Duplicate notification prevention on same day
    Given a test account exists with card ending in "<last_4_digits>"
    And the account is "<days_overdue>" days overdue
    And the amount owed is "<amount_owed>"
    And notification deduplication rules are configured
    When an overdue alert batch job runs at "<first_run_time>"
    Then an overdue alert should be generated and sent
    When a duplicate overdue alert batch job runs at "<second_run_time>" on the same day
    Then the system should detect duplicate notification attempt
    And the second notification should be suppressed
    And a system message should state "Duplicate notification suppressed - alert already sent today for <last_4_digits>"
    When a manual notification trigger is attempted at "<third_run_time>"
    Then the manual trigger should also be blocked due to same-day rule
    And the notification history should show only one entry for the day
    And the deduplication event should be logged

    Examples:
      | last_4_digits | days_overdue | amount_owed | first_run_time | second_run_time | third_run_time |
      | 5555          | 30           | $2,000.00   | 08:00 AM       | 12:00 PM        | 03:00 PM       |
      | 4444          | 45           | $3,500.00   | 09:00 AM       | 01:00 PM        | 05:00 PM       |
      | 3333          | 60           | $4,200.00   | 07:00 AM       | 11:00 AM        | 04:00 PM       |

  # Boundary Test Scenarios

  @boundary @high
  Scenario Outline: Legal action threshold validation
    Given the legal action minimum threshold is configured as "$5,000.00"
    And a test account exists with card ending in "<last_4_digits>"
    And the amount owed is "<amount_owed>"
    And the account is 180+ days overdue
    And all previous collection attempts have been exhausted
    When the legal action eligibility check is run
    Then the account should be evaluated against the threshold
    And the eligibility result should be "<eligibility_result>"
    And the system message should be "<system_message>"
    And the account status should be "<account_status>"
    And legal documentation should be generated "<doc_generated>"

    Examples:
      | last_4_digits | amount_owed | eligibility_result | system_message                                                    | account_status              | doc_generated |
      | 1001          | $4,999.99   | NOT ELIGIBLE       | Amount $4,999.99 below legal action threshold of $5,000.00        | Collection Agency - Active  | NO            |
      | 1002          | $5,000.00   | ELIGIBLE           | Amount meets legal action threshold - proceeding with legal action | Legal Action - Initiated    | YES           |
      | 1003          | $5,000.01   | ELIGIBLE           | Amount exceeds legal action threshold - proceeding with legal action | Legal Action - Initiated    | YES           |
      | 1004          | $7,500.00   | ELIGIBLE           | Amount exceeds legal action threshold - proceeding with legal action | Legal Action - Initiated    | YES           |

  # Non-Functional Test Scenarios

  @non-functional @performance @high
  Scenario: High volume notification processing performance
    Given 10000 test accounts exist with various collection stages
    And accounts are distributed as follows:
      | Collection Stage    | Account Count |
      | Due Reminders       | 3000          |
      | Overdue Alerts      | 4000          |
      | Collection Notices  | 2000          |
      | Payment Plans       | 1000          |
    And all accounts have valid contact information
    And the notification infrastructure is at normal capacity
    When 10000 notifications are queued for batch processing
    And the batch notification job is started
    Then all 10000 notifications should be processed successfully
    And the processing time should be less than or equal to 30 minutes
    And the notification generation rate should be at least 300 notifications per minute
    And system CPU utilization should be less than or equal to 80%
    And system memory utilization should be less than or equal to 75%
    And system network utilization should be less than or equal to 70%
    And all notifications should contain only last 4 digits
    And the success rate should be at least 99.5%
    And failed notifications should be automatically queued for retry
    And the notification queue should be cleared completely
    And no critical errors should appear in system logs
    And all PCI-DSS security controls should remain effective under load

  # Data-Driven Scenario Outlines for Multiple Test Cases

  @positive @data-driven
  Scenario Outline: Collection notifications with various amounts and stages
    Given a cardholder account exists with card ending in "<last_4_digits>"
    And the account is at collection stage "<collection_stage>"
    And the days overdue is "<days_overdue>"
    And the amount owed is "<amount_owed>"
    And the system date is set appropriately for the stage
    When the collection notification process is triggered for the stage
    Then a notification of type "<notification_type>" should be generated
    And the notification should display only last 4 digits "<last_4_digits>"
    And the notification should include amount "<amount_owed>"
    And the account status should be updated to "<expected_status>"
    And the full card number should NOT be exposed
    And the notification should be delivered successfully

    Examples:
      | last_4_digits | collection_stage      | days_overdue | amount_owed | notification_type        | expected_status                    |
      | 1111          | Pre-Due               | -3           | $1,000.00   | Due Reminder             | Active - Reminder Sent             |
      | 2222          | Just Overdue          | 1            | $1,500.00   | Overdue Alert            | Overdue - Day 1                    |
      | 3333          | Early Delinquent      | 30           | $2,000.00   | Overdue Alert            | Overdue - 30 Days                  |
      | 4444          | Significantly Overdue | 60           | $3,500.00   | Collection Notification  | In Collection - Formal Notice Sent |
      | 5555          | Payment Plan Eligible | 75           | $4,000.00   | Payment Plan Proposal    | Payment Plan Offered               |
      | 6666          | Agency Referral       | 120          | $5,500.00   | Agency Referral          | External Collection - Referred     |
      | 7777          | Legal Action          | 180          | $10,000.00  | Legal Documentation      | Litigation - Filed                 |

  @negative @data-driven
  Scenario Outline: Invalid data handling in collection notifications
    Given a test account exists with card ending in "<last_4_digits>"
    And the account has data issue "<data_issue>"
    And the account is "<days_overdue>" days overdue
    When an attempt is made to generate a collection notification
    Then the system should detect the data issue
    And the notification generation should fail with error "<error_message>"
    And no notification should be sent to cardholder
    And an administrator alert should be generated
    And the account should be flagged for correction

    Examples:
      | last_4_digits | data_issue                  | days_overdue | error_message                                      |
      | 0000          | Missing last 4 digits       | 15           | Card identification missing - cannot generate notification |
      | NULL          | NULL card data              | 30           | Card identification missing - cannot generate notification |
      | 9999          | Missing contact information | 45           | Contact information missing - cannot send notification     |
      | 8888          | Invalid email format        | 60           | Invalid contact information - notification delivery failed |
      | 7777          | Missing amount owed         | 75           | Amount data missing - cannot generate notification         |
