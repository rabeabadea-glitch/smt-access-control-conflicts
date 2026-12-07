package thesis

c0 if { true }
c1 if { input["action"] == "erase" }
c2 if { input["record_type"] == "transaction-record" }
c3 if { input["contains_pii"] == "true" }
c4 if { c1; c2; c3 }
rule_0 if { c4 }
c5 if { input["action"] == "erase" }
c6 if { input["record_type"] == "cdd-record" }
c7 if { input["contains_pii"] == "true" }
c8 if { input["legal_hold"] == "false" }
c9 if { c5; c6; c7; c8 }
rule_1 if { c9 }
c10 if { input["role"] == "data-subject" }
c11 if { input["action"] == "read" }
c12 if { input["record_type"] == "customer-file" }
c13 if { input["contains_pii"] == "true" }
c14 if { c10; c11; c12; c13 }
rule_2 if { c14 }
c15 if { input["role"] == "data-subject" }
c16 if { input["action"] == "read" }
c17 if { input["record_type"] == "kyc-file" }
c18 if { input["str_flag"] == "false" }
c19 if { c15; c16; c17; c18 }
rule_3 if { c19 }
c20 if { input["action"] == "log" }
c21 if { input["contains_pii"] == "true" }
c22 if { input["documented_purpose"] == "false" }
c23 if { c20; c21; c22 }
rule_4 if { c23 }
c24 if { input["action"] == "purge" }
c25 if { input["contains_pii"] == "true" }
c26 if { input["retention_age_years"] > 2 }
c27 if { c24; c25; c26 }
rule_5 if { c27 }
c28 if { input["action"] == "transmit" }
c29 if { input["contains_pii"] == "true" }
c30 if { input["legal_basis"] == "false" }
c31 if { c28; c29; c30 }
rule_6 if { c31 }
c32 if { input["action"] == "erase" }
c33 if { input["record_type"] == "trade-communication" }
c34 if { input["contains_pii"] == "true" }
c35 if { c32; c33; c34 }
rule_7 if { c35 }
c36 if { input["action"] == "erase" }
c37 if { input["record_type"] == "order-record" }
c38 if { input["contains_pii"] == "true" }
c39 if { input["legal_hold"] == "false" }
c40 if { c36; c37; c38; c39 }
rule_8 if { c40 }
c41 if { input["action"] == "erase" }
c42 if { input["record_type"] == "transaction-record" }
c43 if { input["retention_age_years"] < 5 }
c44 if { c41; c42; c43 }
rule_9 if { c44 }
c45 if { input["action"] == "erase" }
c46 if { input["record_type"] == "cdd-record" }
c47 if { input["legal_hold"] == "true" }
c48 if { c45; c46; c47 }
rule_10 if { c48 }
c49 if { input["role"] == "data-subject" }
c50 if { input["action"] == "read" }
c51 if { input["record_type"] == "customer-file" }
c52 if { input["str_flag"] == "true" }
c53 if { c49; c50; c51; c52 }
rule_11 if { c53 }
c54 if { input["role"] == "data-subject" }
c55 if { input["action"] == "read" }
c56 if { input["record_type"] == "kyc-file" }
c57 if { input["str_flag"] == "true" }
c58 if { c54; c55; c56; c57 }
rule_12 if { c58 }
c59 if { input["role"] == "investigator" }
c60 if { input["action"] == "display-full-pan" }
c61 if { input["record_type"] == "cardholder-data" }
c62 if { c59; c60; c61 }
rule_13 if { c62 }
c63 if { input["role"] == "investigator" }
c64 if { input["action"] == "display-full-pan" }
c65 if { input["record_type"] == "payment-card-record" }
c66 if { input["legitimate_need"] == "true" }
c67 if { c63; c64; c65; c66 }
rule_14 if { c67 }
c68 if { input["action"] == "force-password-change" }
c69 if { input["record_type"] == "svc-credential" }
c70 if { input["sole_factor"] == "true" }
c71 if { c68; c69; c70 }
rule_15 if { c71 }
c72 if { input["action"] == "log" }
c73 if { input["record_type"] == "chd-access-event" }
c74 if { c72; c73 }
rule_16 if { c74 }
c75 if { input["action"] == "display-full-pan" }
c76 if { input["record_type"] == "cardholder-data" }
c77 if { c75; c76 }
rule_17 if { c77 }
c78 if { input["action"] == "display-full-pan" }
c79 if { input["record_type"] == "payment-card-record" }
c80 if { input["legitimate_need"] == "false" }
c81 if { c78; c79; c80 }
rule_18 if { c81 }
c82 if { input["action"] == "force-password-change" }
c83 if { input["record_type"] == "svc-credential" }
c84 if { input["sole_factor"] == "false" }
c85 if { c82; c83; c84 }
rule_19 if { c85 }
c86 if { input["action"] == "purge" }
c87 if { input["record_type"] == "audit-workpaper" }
c88 if { input["retention_age_years"] < 7 }
c89 if { c86; c87; c88 }
rule_20 if { c89 }
c90 if { input["action"] == "transmit" }
c91 if { input["record_type"] == "incident-report" }
c92 if { c90; c91 }
rule_21 if { c92 }
c93 if { input["action"] == "transmit" }
c94 if { input["record_type"] == "major-incident-report" }
c95 if { input["legal_basis"] == "true" }
c96 if { c93; c94; c95 }
rule_22 if { c96 }
c97 if { input["role"] == "hr-manager" }
c98 if { input["action"] == "read" }
c99 if { input["record_type"] == "leave-request" }
c100 if { c97; c98; c99 }
rule_23 if { c100 }
c101 if { input["role"] == "guest" }
c102 if { input["action"] == "write" }
c103 if { input["record_type"] == "system-config" }
c104 if { c101; c102; c103 }
rule_24 if { c104 }
c105 if { input["role"] == "customer" }
c106 if { input["action"] == "initiate-payment" }
c107 if { input["record_type"] == "payment-order" }
c108 if { c105; c106; c107 }
rule_25 if { c108 }
c109 if { input["role"] == "customer" }
c110 if { input["action"] == "initiate-payment" }
c111 if { input["record_type"] == "low-value-payment" }
c112 if { input["sca_exemption"] == "true" }
c113 if { c109; c110; c111; c112 }
rule_26 if { c113 }
c114 if { input["role"] == "data-subject" }
c115 if { input["action"] == "read" }
c116 if { input["record_type"] == "customer-file" }
c117 if { input["contains_pii"] == "true" }
c118 if { c114; c115; c116; c117 }
rule_27 if { c118 }
c119 if { input["role"] == "support-agent" }
c120 if { input["action"] == "display-full-pan" }
c121 if { input["record_type"] == "cardholder-data" }
c122 if { c119; c120; c121 }
rule_28 if { c122 }
c123 if { input["role"] == "hr-manager" }
c124 if { input["action"] == "write" }
c125 if { input["record_type"] == "leave-request" }
c126 if { c123; c124; c125 }
rule_29 if { c126 }
c127 if { input["action"] == "erase" }
c128 if { input["record_type"] == "trade-communication" }
c129 if { input["retention_age_years"] < 5 }
c130 if { c127; c128; c129 }
rule_30 if { c130 }
c131 if { input["action"] == "erase" }
c132 if { input["record_type"] == "order-record" }
c133 if { input["legal_hold"] == "true" }
c134 if { c131; c132; c133 }
rule_31 if { c134 }
c135 if { input["role"] == "compliance-officer" }
c136 if { input["action"] == "read" }
c137 if { input["record_type"] == "trade-communication" }
c138 if { c135; c136; c137 }
rule_32 if { c138 }
c139 if { input["action"] == "initiate-payment" }
c140 if { input["record_type"] == "payment-order" }
c141 if { input["sole_factor"] == "true" }
c142 if { c139; c140; c141 }
rule_33 if { c142 }
c143 if { input["action"] == "initiate-payment" }
c144 if { input["record_type"] == "low-value-payment" }
c145 if { input["sole_factor"] == "true" }
c146 if { input["sca_exemption"] == "false" }
c147 if { c143; c144; c145; c146 }
rule_34 if { c147 }
c148 if { input["role"] == "tpp" }
c149 if { input["action"] == "read" }
c150 if { input["record_type"] == "account-data" }
c151 if { input["legal_basis"] == "true" }
c152 if { c148; c149; c150; c151 }
rule_35 if { c152 }
c153 if { input["role"] == "tpp" }
c154 if { input["action"] == "read" }
c155 if { input["record_type"] == "payment-account" }
c156 if { input["legal_basis"] == "true" }
c157 if { input["qwac_valid"] == "true" }
c158 if { c153; c154; c155; c156; c157 }
rule_36 if { c158 }
c159 if { input["role"] == "account-holder" }
c160 if { input["action"] == "read" }
c161 if { input["record_type"] == "payment-account" }
c162 if { c159; c160; c161 }
rule_37 if { c162 }
c163 if { input["role"] == "tpp" }
c164 if { input["action"] == "read" }
c165 if { input["record_type"] == "account-data" }
c166 if { input["qwac_valid"] == "false" }
c167 if { c163; c164; c165; c166 }
rule_38 if { c167 }
c168 if { input["role"] == "tpp" }
c169 if { input["action"] == "read" }
c170 if { input["record_type"] == "payment-account" }
c171 if { input["qwac_valid"] == "false" }
c172 if { c168; c169; c170; c171 }
rule_39 if { c172 }
c173 if { input["action"] == "erase" }
c174 if { input["record_type"] == "wire-transfer-record" }
c175 if { input["retention_age_years"] < 5 }
c176 if { c173; c174; c175 }
rule_40 if { c176 }
c177 if { input["action"] == "erase" }
c178 if { input["record_type"] == "consumer-account-record" }
c179 if { input["legal_hold"] == "true" }
c180 if { c177; c178; c179 }
rule_41 if { c180 }
c181 if { input["role"] == "investigator" }
c182 if { input["action"] == "read" }
c183 if { input["record_type"] == "wire-transfer-record" }
c184 if { c181; c182; c183 }
rule_42 if { c184 }
c185 if { input["action"] == "erase" }
c186 if { input["record_type"] == "wire-transfer-record" }
c187 if { input["contains_pii"] == "true" }
c188 if { c185; c186; c187 }
rule_43 if { c188 }
c189 if { input["action"] == "erase" }
c190 if { input["record_type"] == "consumer-account-record" }
c191 if { input["contains_pii"] == "true" }
c192 if { input["legal_hold"] == "false" }
c193 if { c189; c190; c191; c192 }
rule_44 if { c193 }
c194 if { input["role"] == "data-subject" }
c195 if { input["action"] == "read" }
c196 if { input["record_type"] == "consumer-account-record" }
c197 if { c194; c195; c196 }
rule_45 if { c197 }
c198 if { input["action"] == "log" }
c199 if { input["record_type"] == "admin-activity" }
c200 if { c198; c199 }
rule_46 if { c200 }
c201 if { input["action"] == "log" }
c202 if { input["record_type"] == "security-event" }
c203 if { input["documented_purpose"] == "true" }
c204 if { c201; c202; c203 }
rule_47 if { c204 }
c205 if { input["role"] == "guest" }
c206 if { input["action"] == "read" }
c207 if { input["record_type"] == "admin-activity" }
c208 if { c205; c206; c207 }
rule_48 if { c208 }
c209 if { input["action"] == "transmit" }
c210 if { input["record_type"] == "significant-incident-notification" }
c211 if { c209; c210 }
rule_49 if { c211 }
c212 if { input["action"] == "transmit" }
c213 if { input["record_type"] == "early-warning" }
c214 if { input["legal_basis"] == "true" }
c215 if { c212; c213; c214 }
rule_50 if { c215 }
c216 if { input["role"] == "ciso" }
c217 if { input["action"] == "read" }
c218 if { input["record_type"] == "significant-incident-notification" }
c219 if { c216; c217; c218 }
rule_51 if { c219 }
c220 if { input["action"] == "erase" }
c221 if { input["record_type"] == "transaction-record" }
c222 if { input["retention_age_years"] < 5 }
c223 if { c220; c221; c222 }
c224 if { input["action"] == "erase" }
c225 if { input["record_type"] == "transaction-record" }
c226 if { input["contains_pii"] == "true" }
c227 if { input["retention_age_years"] >= 5 }
c228 if { c224; c225; c226; c227 }
c229 if { input["role"] == "data-subject" }
c230 if { input["action"] == "read" }
c231 if { input["record_type"] == "customer-file" }
c232 if { input["str_flag"] == "true" }
c233 if { c229; c230; c231; c232 }
c234 if { input["role"] == "data-subject" }
c235 if { input["action"] == "read" }
c236 if { input["record_type"] == "customer-file" }
c237 if { input["contains_pii"] == "true" }
c238 if { input["str_flag"] == "false" }
c239 if { c234; c235; c236; c237; c238 }
c240 if { input["role"] == "investigator" }
c241 if { input["action"] == "display-full-pan" }
c242 if { input["record_type"] == "cardholder-data" }
c243 if { c240; c241; c242 }
c244 if { input["action"] == "log" }
c245 if { input["record_type"] == "chd-access-event" }
c246 if { c244; c245 }
c247 if { input["action"] == "purge" }
c248 if { input["record_type"] == "audit-workpaper" }
c249 if { input["retention_age_years"] < 7 }
c250 if { c247; c248; c249 }
c251 if { input["action"] == "transmit" }
c252 if { input["record_type"] == "incident-report" }
c253 if { c251; c252 }
c254 if { input["role"] == "guest" }
c255 if { input["action"] == "write" }
c256 if { input["record_type"] == "system-config" }
c257 if { c254; c255; c256 }
c258 if { input["action"] == "erase" }
c259 if { input["record_type"] == "trade-communication" }
c260 if { input["retention_age_years"] < 5 }
c261 if { c258; c259; c260 }
c262 if { input["action"] == "erase" }
c263 if { input["record_type"] == "trade-communication" }
c264 if { input["contains_pii"] == "true" }
c265 if { input["retention_age_years"] >= 5 }
c266 if { c262; c263; c264; c265 }
c267 if { input["action"] == "initiate-payment" }
c268 if { input["record_type"] == "payment-order" }
c269 if { input["sole_factor"] == "true" }
c270 if { c267; c268; c269 }
c271 if { input["role"] == "customer" }
c272 if { input["action"] == "initiate-payment" }
c273 if { input["record_type"] == "payment-order" }
c274 if { input["sole_factor"] == "false" }
c275 if { c271; c272; c273; c274 }
c276 if { input["action"] == "erase" }
c277 if { input["record_type"] == "wire-transfer-record" }
c278 if { input["retention_age_years"] < 5 }
c279 if { c276; c277; c278 }
c280 if { input["action"] == "erase" }
c281 if { input["record_type"] == "wire-transfer-record" }
c282 if { input["contains_pii"] == "true" }
c283 if { input["retention_age_years"] >= 5 }
c284 if { c280; c281; c282; c283 }
c285 if { input["action"] == "log" }
c286 if { input["record_type"] == "admin-activity" }
c287 if { input["contains_pii"] == "true" }
c288 if { input["documented_purpose"] == "false" }
c289 if { c285; c286; c287; c288 }
c290 if { input["action"] == "log" }
c291 if { input["record_type"] == "admin-activity" }
c292 if { input["documented_purpose"] != "false" }
c293 if { c290; c291; c292 }
c294 if { input["role"] == "support-agent" }
c295 if { input["action"] == "display-full-pan" }
c296 if { input["record_type"] == "cardholder-data" }
c297 if { c294; c295; c296 }
c298 if { input["action"] == "transmit" }
c299 if { input["record_type"] == "significant-incident-notification" }
c300 if { c298; c299 }
c301 if { input["role"] == "tpp" }
c302 if { input["action"] == "read" }
c303 if { input["record_type"] == "account-data" }
c304 if { input["qwac_valid"] == "false" }
c305 if { c301; c302; c303; c304 }
c306 if { input["role"] == "tpp" }
c307 if { input["action"] == "read" }
c308 if { input["record_type"] == "account-data" }
c309 if { input["legal_basis"] == "true" }
c310 if { input["qwac_valid"] == "true" }
c311 if { c306; c307; c308; c309; c310 }
