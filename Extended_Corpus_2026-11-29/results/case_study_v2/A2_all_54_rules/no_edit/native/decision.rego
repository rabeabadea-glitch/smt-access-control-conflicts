package thesis

valid if {
    is_object(input)
    count(input) == 15
    is_string(input["action"])
    input["action"] in {"display-full-pan", "erase", "force-password-change", "initiate-payment", "log", "purge", "read", "transmit", "write", "__OTHER__"}
    is_string(input["record_type"])
    input["record_type"] in {"account-data", "admin-activity", "audit-workpaper", "cardholder-data", "cdd-record", "chd-access-event", "consumer-account-record", "credential", "customer-file", "early-warning", "incident-report", "kyc-file", "leave-request", "low-value-payment", "major-incident-report", "order-record", "payment-account", "payment-card-record", "payment-order", "security-event", "significant-incident-notification", "svc-credential", "system-config", "trade-communication", "transaction-record", "wire-transfer-record", "__OTHER__"}
    is_string(input["contains_pii"])
    input["contains_pii"] in {"true", "__OTHER__"}
    is_string(input["legal_hold"])
    input["legal_hold"] in {"false", "true", "__OTHER__"}
    is_string(input["role"])
    input["role"] in {"account-holder", "ciso", "compliance-officer", "customer", "data-subject", "guest", "hr-manager", "investigator", "support-agent", "tpp", "__OTHER__"}
    is_string(input["str_flag"])
    input["str_flag"] in {"false", "true", "__OTHER__"}
    is_string(input["documented_purpose"])
    input["documented_purpose"] in {"false", "true", "__OTHER__"}
    is_number(input["retention_age_years"])
    input["retention_age_years"] == floor(input["retention_age_years"])
    input["retention_age_years"] >= 1
    input["retention_age_years"] <= 8
    is_string(input["legal_basis"])
    input["legal_basis"] in {"false", "true", "__OTHER__"}
    is_string(input["legitimate_need"])
    input["legitimate_need"] in {"false", "true", "__OTHER__"}
    is_number(input["password_age_days"])
    input["password_age_days"] == floor(input["password_age_days"])
    input["password_age_days"] >= 89
    input["password_age_days"] <= 91
    is_string(input["sole_factor"])
    input["sole_factor"] in {"false", "true", "__OTHER__"}
    is_string(input["compromise_evidence"])
    input["compromise_evidence"] in {"false", "__OTHER__"}
    is_string(input["sca_exemption"])
    input["sca_exemption"] in {"false", "true", "__OTHER__"}
    is_string(input["qwac_valid"])
    input["qwac_valid"] in {"false", "true", "__OTHER__"}
    c0
}

matched contains "GDPR-17-erase-ungoverned" if { valid; rule_0 }
matched contains "GDPR-17-erase-governed" if { valid; rule_1 }
matched contains "GDPR-15-subject-access-ungoverned" if { valid; rule_2 }
matched contains "GDPR-15-subject-access-governed" if { valid; rule_3 }
matched contains "GDPR-5c-minimisation" if { valid; rule_4 }
matched contains "GDPR-5e-storage-purge" if { valid; rule_5 }
matched contains "GDPR-6-restrict-transfer-ungoverned" if { valid; rule_6 }
matched contains "GDPR-17-erase-communications-ungoverned" if { valid; rule_7 }
matched contains "GDPR-17-erase-orders-governed" if { valid; rule_8 }
matched contains "AMLD-40-retain-txn" if { valid; rule_9 }
matched contains "AMLD-40-retain-cdd-governed" if { valid; rule_10 }
matched contains "AMLD-39-tipping-off" if { valid; rule_11 }
matched contains "AMLD-39-tipping-off-governed" if { valid; rule_12 }
matched contains "AMLD-investigator-full-pan" if { valid; rule_13 }
matched contains "AMLD-investigator-full-pan-governed" if { valid; rule_14 }
matched contains "PCI-8-3-9-rotate-password" if { valid; rule_15 }
matched contains "PCI-8-3-9-rotate-password-governed" if { valid; rule_16 }
matched contains "PCI-10-2-log-access" if { valid; rule_17 }
matched contains "PCI-3-3-mask-pan" if { valid; rule_18 }
matched contains "PCI-3-3-mask-pan-governed" if { valid; rule_19 }
matched contains "NIST-63B-no-forced-rotation" if { valid; rule_20 }
matched contains "NIST-63B-no-forced-rotation-governed" if { valid; rule_21 }
matched contains "SOX-802-retain-audit" if { valid; rule_22 }
matched contains "DORA-19-report-incident" if { valid; rule_23 }
matched contains "DORA-19-report-incident-governed" if { valid; rule_24 }
matched contains "INT-hr-view-leave" if { valid; rule_25 }
matched contains "INT-deny-guest-write-config" if { valid; rule_26 }
matched contains "INT-one-click-payment" if { valid; rule_27 }
matched contains "INT-one-click-payment-governed" if { valid; rule_28 }
matched contains "INT-no-customer-file-self-service" if { valid; rule_29 }
matched contains "INT-support-full-pan" if { valid; rule_30 }
matched contains "INT-hr-update-leave" if { valid; rule_31 }
matched contains "MIFID2-16-7-retain-communications" if { valid; rule_32 }
matched contains "MIFID2-16-6-retain-orders-governed" if { valid; rule_33 }
matched contains "MIFID2-compliance-review" if { valid; rule_34 }
matched contains "PSD2-97-require-sca" if { valid; rule_35 }
matched contains "PSD2-97-require-sca-governed" if { valid; rule_36 }
matched contains "PSD2-67-ais-access" if { valid; rule_37 }
matched contains "PSD2-67-ais-access-governed" if { valid; rule_38 }
matched contains "PSD2-account-holder-read" if { valid; rule_39 }
matched contains "RTS-34-identify-tpp" if { valid; rule_40 }
matched contains "RTS-34-identify-tpp-governed" if { valid; rule_41 }
matched contains "BSA-1010-430-retain-wire-records" if { valid; rule_42 }
matched contains "BSA-1010-430-retain-accounts-governed" if { valid; rule_43 }
matched contains "BSA-investigator-read-wires" if { valid; rule_44 }
matched contains "CCPA-105-delete-ungoverned" if { valid; rule_45 }
matched contains "CCPA-105-delete-governed" if { valid; rule_46 }
matched contains "CCPA-110-right-to-know" if { valid; rule_47 }
matched contains "ISO-8-15-log-admin-activity" if { valid; rule_48 }
matched contains "ISO-8-15-log-security-events-governed" if { valid; rule_49 }
matched contains "ISO-8-15-protect-logs" if { valid; rule_50 }
matched contains "NIS2-23-notify-incident" if { valid; rule_51 }
matched contains "NIS2-23-early-warning-governed" if { valid; rule_52 }
matched contains "NIS2-ciso-read" if { valid; rule_53 }
permit if { valid; rule_0 }
permit if { valid; rule_1 }
permit if { valid; rule_2 }
permit if { valid; rule_3 }
permit if { valid; rule_5 }
permit if { valid; rule_7 }
permit if { valid; rule_8 }
permit if { valid; rule_13 }
permit if { valid; rule_14 }
permit if { valid; rule_15 }
permit if { valid; rule_16 }
permit if { valid; rule_17 }
permit if { valid; rule_23 }
permit if { valid; rule_24 }
permit if { valid; rule_25 }
permit if { valid; rule_27 }
permit if { valid; rule_28 }
permit if { valid; rule_30 }
permit if { valid; rule_31 }
permit if { valid; rule_34 }
permit if { valid; rule_37 }
permit if { valid; rule_38 }
permit if { valid; rule_39 }
permit if { valid; rule_44 }
permit if { valid; rule_45 }
permit if { valid; rule_46 }
permit if { valid; rule_47 }
permit if { valid; rule_48 }
permit if { valid; rule_49 }
permit if { valid; rule_51 }
permit if { valid; rule_52 }
permit if { valid; rule_53 }
default permit := false
deny if { valid; rule_4 }
deny if { valid; rule_6 }
deny if { valid; rule_9 }
deny if { valid; rule_10 }
deny if { valid; rule_11 }
deny if { valid; rule_12 }
deny if { valid; rule_18 }
deny if { valid; rule_19 }
deny if { valid; rule_20 }
deny if { valid; rule_21 }
deny if { valid; rule_22 }
deny if { valid; rule_26 }
deny if { valid; rule_29 }
deny if { valid; rule_32 }
deny if { valid; rule_33 }
deny if { valid; rule_35 }
deny if { valid; rule_36 }
deny if { valid; rule_40 }
deny if { valid; rule_41 }
deny if { valid; rule_42 }
deny if { valid; rule_43 }
deny if { valid; rule_50 }
default deny := false

decision := "InvalidRequest" if { not valid }
decision := "Conflict" if { valid; permit; deny }
decision := "Permit" if { valid; permit; not deny }
decision := "Deny" if { valid; deny; not permit }
decision := "NotApplicable" if { valid; not permit; not deny }
allow := decision == "Permit"
result := {"decision": decision, "matched": sort(matched), "allow": allow}
