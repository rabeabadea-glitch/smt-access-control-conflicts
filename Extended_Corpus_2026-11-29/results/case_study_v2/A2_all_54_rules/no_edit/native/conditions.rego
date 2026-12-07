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
c69 if { input["record_type"] == "credential" }
c70 if { input["password_age_days"] > 90 }
c71 if { c68; c69; c70 }
rule_15 if { c71 }
c72 if { input["action"] == "force-password-change" }
c73 if { input["record_type"] == "svc-credential" }
c74 if { input["sole_factor"] == "true" }
c75 if { c72; c73; c74 }
rule_16 if { c75 }
c76 if { input["action"] == "log" }
c77 if { input["record_type"] == "chd-access-event" }
c78 if { c76; c77 }
rule_17 if { c78 }
c79 if { input["action"] == "display-full-pan" }
c80 if { input["record_type"] == "cardholder-data" }
c81 if { c79; c80 }
rule_18 if { c81 }
c82 if { input["action"] == "display-full-pan" }
c83 if { input["record_type"] == "payment-card-record" }
c84 if { input["legitimate_need"] == "false" }
c85 if { c82; c83; c84 }
rule_19 if { c85 }
c86 if { input["action"] == "force-password-change" }
c87 if { input["record_type"] == "credential" }
c88 if { input["compromise_evidence"] == "false" }
c89 if { c86; c87; c88 }
rule_20 if { c89 }
c90 if { input["action"] == "force-password-change" }
c91 if { input["record_type"] == "svc-credential" }
c92 if { input["sole_factor"] == "false" }
c93 if { c90; c91; c92 }
rule_21 if { c93 }
c94 if { input["action"] == "purge" }
c95 if { input["record_type"] == "audit-workpaper" }
c96 if { input["retention_age_years"] < 7 }
c97 if { c94; c95; c96 }
rule_22 if { c97 }
c98 if { input["action"] == "transmit" }
c99 if { input["record_type"] == "incident-report" }
c100 if { c98; c99 }
rule_23 if { c100 }
c101 if { input["action"] == "transmit" }
c102 if { input["record_type"] == "major-incident-report" }
c103 if { input["legal_basis"] == "true" }
c104 if { c101; c102; c103 }
rule_24 if { c104 }
c105 if { input["role"] == "hr-manager" }
c106 if { input["action"] == "read" }
c107 if { input["record_type"] == "leave-request" }
c108 if { c105; c106; c107 }
rule_25 if { c108 }
c109 if { input["role"] == "guest" }
c110 if { input["action"] == "write" }
c111 if { input["record_type"] == "system-config" }
c112 if { c109; c110; c111 }
rule_26 if { c112 }
c113 if { input["role"] == "customer" }
c114 if { input["action"] == "initiate-payment" }
c115 if { input["record_type"] == "payment-order" }
c116 if { c113; c114; c115 }
rule_27 if { c116 }
c117 if { input["role"] == "customer" }
c118 if { input["action"] == "initiate-payment" }
c119 if { input["record_type"] == "low-value-payment" }
c120 if { input["sca_exemption"] == "true" }
c121 if { c117; c118; c119; c120 }
rule_28 if { c121 }
c122 if { input["role"] == "data-subject" }
c123 if { input["action"] == "read" }
c124 if { input["record_type"] == "customer-file" }
c125 if { input["contains_pii"] == "true" }
c126 if { c122; c123; c124; c125 }
rule_29 if { c126 }
c127 if { input["role"] == "support-agent" }
c128 if { input["action"] == "display-full-pan" }
c129 if { input["record_type"] == "cardholder-data" }
c130 if { c127; c128; c129 }
rule_30 if { c130 }
c131 if { input["role"] == "hr-manager" }
c132 if { input["action"] == "write" }
c133 if { input["record_type"] == "leave-request" }
c134 if { c131; c132; c133 }
rule_31 if { c134 }
c135 if { input["action"] == "erase" }
c136 if { input["record_type"] == "trade-communication" }
c137 if { input["retention_age_years"] < 5 }
c138 if { c135; c136; c137 }
rule_32 if { c138 }
c139 if { input["action"] == "erase" }
c140 if { input["record_type"] == "order-record" }
c141 if { input["legal_hold"] == "true" }
c142 if { c139; c140; c141 }
rule_33 if { c142 }
c143 if { input["role"] == "compliance-officer" }
c144 if { input["action"] == "read" }
c145 if { input["record_type"] == "trade-communication" }
c146 if { c143; c144; c145 }
rule_34 if { c146 }
c147 if { input["action"] == "initiate-payment" }
c148 if { input["record_type"] == "payment-order" }
c149 if { input["sole_factor"] == "true" }
c150 if { c147; c148; c149 }
rule_35 if { c150 }
c151 if { input["action"] == "initiate-payment" }
c152 if { input["record_type"] == "low-value-payment" }
c153 if { input["sole_factor"] == "true" }
c154 if { input["sca_exemption"] == "false" }
c155 if { c151; c152; c153; c154 }
rule_36 if { c155 }
c156 if { input["role"] == "tpp" }
c157 if { input["action"] == "read" }
c158 if { input["record_type"] == "account-data" }
c159 if { input["legal_basis"] == "true" }
c160 if { c156; c157; c158; c159 }
rule_37 if { c160 }
c161 if { input["role"] == "tpp" }
c162 if { input["action"] == "read" }
c163 if { input["record_type"] == "payment-account" }
c164 if { input["legal_basis"] == "true" }
c165 if { input["qwac_valid"] == "true" }
c166 if { c161; c162; c163; c164; c165 }
rule_38 if { c166 }
c167 if { input["role"] == "account-holder" }
c168 if { input["action"] == "read" }
c169 if { input["record_type"] == "payment-account" }
c170 if { c167; c168; c169 }
rule_39 if { c170 }
c171 if { input["role"] == "tpp" }
c172 if { input["action"] == "read" }
c173 if { input["record_type"] == "account-data" }
c174 if { input["qwac_valid"] == "false" }
c175 if { c171; c172; c173; c174 }
rule_40 if { c175 }
c176 if { input["role"] == "tpp" }
c177 if { input["action"] == "read" }
c178 if { input["record_type"] == "payment-account" }
c179 if { input["qwac_valid"] == "false" }
c180 if { c176; c177; c178; c179 }
rule_41 if { c180 }
c181 if { input["action"] == "erase" }
c182 if { input["record_type"] == "wire-transfer-record" }
c183 if { input["retention_age_years"] < 5 }
c184 if { c181; c182; c183 }
rule_42 if { c184 }
c185 if { input["action"] == "erase" }
c186 if { input["record_type"] == "consumer-account-record" }
c187 if { input["legal_hold"] == "true" }
c188 if { c185; c186; c187 }
rule_43 if { c188 }
c189 if { input["role"] == "investigator" }
c190 if { input["action"] == "read" }
c191 if { input["record_type"] == "wire-transfer-record" }
c192 if { c189; c190; c191 }
rule_44 if { c192 }
c193 if { input["action"] == "erase" }
c194 if { input["record_type"] == "wire-transfer-record" }
c195 if { input["contains_pii"] == "true" }
c196 if { c193; c194; c195 }
rule_45 if { c196 }
c197 if { input["action"] == "erase" }
c198 if { input["record_type"] == "consumer-account-record" }
c199 if { input["contains_pii"] == "true" }
c200 if { input["legal_hold"] == "false" }
c201 if { c197; c198; c199; c200 }
rule_46 if { c201 }
c202 if { input["role"] == "data-subject" }
c203 if { input["action"] == "read" }
c204 if { input["record_type"] == "consumer-account-record" }
c205 if { c202; c203; c204 }
rule_47 if { c205 }
c206 if { input["action"] == "log" }
c207 if { input["record_type"] == "admin-activity" }
c208 if { c206; c207 }
rule_48 if { c208 }
c209 if { input["action"] == "log" }
c210 if { input["record_type"] == "security-event" }
c211 if { input["documented_purpose"] == "true" }
c212 if { c209; c210; c211 }
rule_49 if { c212 }
c213 if { input["role"] == "guest" }
c214 if { input["action"] == "read" }
c215 if { input["record_type"] == "admin-activity" }
c216 if { c213; c214; c215 }
rule_50 if { c216 }
c217 if { input["action"] == "transmit" }
c218 if { input["record_type"] == "significant-incident-notification" }
c219 if { c217; c218 }
rule_51 if { c219 }
c220 if { input["action"] == "transmit" }
c221 if { input["record_type"] == "early-warning" }
c222 if { input["legal_basis"] == "true" }
c223 if { c220; c221; c222 }
rule_52 if { c223 }
c224 if { input["role"] == "ciso" }
c225 if { input["action"] == "read" }
c226 if { input["record_type"] == "significant-incident-notification" }
c227 if { c224; c225; c226 }
rule_53 if { c227 }
c228 if { input["action"] == "erase" }
c229 if { input["record_type"] == "transaction-record" }
c230 if { input["retention_age_years"] < 5 }
c231 if { c228; c229; c230 }
c232 if { input["action"] == "erase" }
c233 if { input["record_type"] == "transaction-record" }
c234 if { input["contains_pii"] == "true" }
c235 if { input["retention_age_years"] >= 5 }
c236 if { c232; c233; c234; c235 }
c237 if { input["role"] == "data-subject" }
c238 if { input["action"] == "read" }
c239 if { input["record_type"] == "customer-file" }
c240 if { input["str_flag"] == "true" }
c241 if { c237; c238; c239; c240 }
c242 if { input["role"] == "data-subject" }
c243 if { input["action"] == "read" }
c244 if { input["record_type"] == "customer-file" }
c245 if { input["contains_pii"] == "true" }
c246 if { input["str_flag"] == "false" }
c247 if { c242; c243; c244; c245; c246 }
c248 if { input["role"] == "investigator" }
c249 if { input["action"] == "display-full-pan" }
c250 if { input["record_type"] == "cardholder-data" }
c251 if { c248; c249; c250 }
c252 if { input["action"] == "log" }
c253 if { input["record_type"] == "chd-access-event" }
c254 if { c252; c253 }
c255 if { input["action"] == "purge" }
c256 if { input["record_type"] == "audit-workpaper" }
c257 if { input["retention_age_years"] < 7 }
c258 if { c255; c256; c257 }
c259 if { input["action"] == "transmit" }
c260 if { input["record_type"] == "incident-report" }
c261 if { c259; c260 }
c262 if { input["role"] == "guest" }
c263 if { input["action"] == "write" }
c264 if { input["record_type"] == "system-config" }
c265 if { c262; c263; c264 }
c266 if { input["action"] == "erase" }
c267 if { input["record_type"] == "trade-communication" }
c268 if { input["retention_age_years"] < 5 }
c269 if { c266; c267; c268 }
c270 if { input["action"] == "erase" }
c271 if { input["record_type"] == "trade-communication" }
c272 if { input["contains_pii"] == "true" }
c273 if { input["retention_age_years"] >= 5 }
c274 if { c270; c271; c272; c273 }
c275 if { input["action"] == "initiate-payment" }
c276 if { input["record_type"] == "payment-order" }
c277 if { input["sole_factor"] == "true" }
c278 if { c275; c276; c277 }
c279 if { input["role"] == "customer" }
c280 if { input["action"] == "initiate-payment" }
c281 if { input["record_type"] == "payment-order" }
c282 if { input["sole_factor"] == "false" }
c283 if { c279; c280; c281; c282 }
c284 if { input["action"] == "erase" }
c285 if { input["record_type"] == "wire-transfer-record" }
c286 if { input["retention_age_years"] < 5 }
c287 if { c284; c285; c286 }
c288 if { input["action"] == "erase" }
c289 if { input["record_type"] == "wire-transfer-record" }
c290 if { input["contains_pii"] == "true" }
c291 if { input["retention_age_years"] >= 5 }
c292 if { c288; c289; c290; c291 }
c293 if { input["action"] == "log" }
c294 if { input["record_type"] == "admin-activity" }
c295 if { input["contains_pii"] == "true" }
c296 if { input["documented_purpose"] == "false" }
c297 if { c293; c294; c295; c296 }
c298 if { input["action"] == "log" }
c299 if { input["record_type"] == "admin-activity" }
c300 if { input["documented_purpose"] != "false" }
c301 if { c298; c299; c300 }
c302 if { input["role"] == "support-agent" }
c303 if { input["action"] == "display-full-pan" }
c304 if { input["record_type"] == "cardholder-data" }
c305 if { c302; c303; c304 }
c306 if { input["action"] == "transmit" }
c307 if { input["record_type"] == "significant-incident-notification" }
c308 if { c306; c307 }
c309 if { input["role"] == "tpp" }
c310 if { input["action"] == "read" }
c311 if { input["record_type"] == "account-data" }
c312 if { input["qwac_valid"] == "false" }
c313 if { c309; c310; c311; c312 }
c314 if { input["role"] == "tpp" }
c315 if { input["action"] == "read" }
c316 if { input["record_type"] == "account-data" }
c317 if { input["legal_basis"] == "true" }
c318 if { input["qwac_valid"] == "true" }
c319 if { c314; c315; c316; c317; c318 }
