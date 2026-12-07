package thesis

c0 if { true }
c1 if { input["action"] == "erase" }
c2 if { input["record_type"] == "transaction-record" }
c3 if { input["contains_pii"] == "true" }
c4 if { c1; c2; c3 }
c5 if { input["action"] == "erase" }
c6 if { input["record_type"] == "transaction-record" }
c7 if { input["retention_age_years"] < 5 }
c8 if { c5; c6; c7 }
c9 if { not c8 }
c10 if { c4; c9 }
rule_0 if { c10 }
c11 if { input["action"] == "erase" }
c12 if { input["record_type"] == "cdd-record" }
c13 if { input["contains_pii"] == "true" }
c14 if { input["legal_hold"] == "false" }
c15 if { c11; c12; c13; c14 }
rule_1 if { c15 }
c16 if { input["role"] == "data-subject" }
c17 if { input["action"] == "read" }
c18 if { input["record_type"] == "customer-file" }
c19 if { input["contains_pii"] == "true" }
c20 if { c16; c17; c18; c19 }
c21 if { input["role"] == "data-subject" }
c22 if { input["action"] == "read" }
c23 if { input["record_type"] == "customer-file" }
c24 if { input["str_flag"] == "true" }
c25 if { c21; c22; c23; c24 }
c26 if { not c25 }
c27 if { c20; c26 }
rule_2 if { c27 }
c28 if { input["role"] == "data-subject" }
c29 if { input["action"] == "read" }
c30 if { input["record_type"] == "kyc-file" }
c31 if { input["str_flag"] == "false" }
c32 if { c28; c29; c30; c31 }
rule_3 if { c32 }
c33 if { input["action"] == "log" }
c34 if { input["contains_pii"] == "true" }
c35 if { input["documented_purpose"] == "false" }
c36 if { c33; c34; c35 }
c37 if { input["action"] == "log" }
c38 if { input["record_type"] == "chd-access-event" }
c39 if { c37; c38 }
c40 if { not c39 }
c41 if { c36; c40 }
rule_4 if { c41 }
c42 if { input["action"] == "purge" }
c43 if { input["contains_pii"] == "true" }
c44 if { input["retention_age_years"] > 2 }
c45 if { c42; c43; c44 }
c46 if { input["action"] == "purge" }
c47 if { input["record_type"] == "audit-workpaper" }
c48 if { input["retention_age_years"] < 7 }
c49 if { c46; c47; c48 }
c50 if { not c49 }
c51 if { c45; c50 }
rule_5 if { c51 }
c52 if { input["action"] == "transmit" }
c53 if { input["contains_pii"] == "true" }
c54 if { input["legal_basis"] == "false" }
c55 if { c52; c53; c54 }
c56 if { input["action"] == "transmit" }
c57 if { input["record_type"] == "incident-report" }
c58 if { c56; c57 }
c59 if { not c58 }
c60 if { c55; c59 }
c61 if { input["action"] == "transmit" }
c62 if { input["record_type"] == "significant-incident-notification" }
c63 if { c61; c62 }
c64 if { not c63 }
c65 if { c60; c64 }
rule_6 if { c65 }
c66 if { input["action"] == "erase" }
c67 if { input["record_type"] == "trade-communication" }
c68 if { input["contains_pii"] == "true" }
c69 if { c66; c67; c68 }
c70 if { input["action"] == "erase" }
c71 if { input["record_type"] == "trade-communication" }
c72 if { input["retention_age_years"] < 5 }
c73 if { c70; c71; c72 }
c74 if { not c73 }
c75 if { c69; c74 }
rule_7 if { c75 }
c76 if { input["action"] == "erase" }
c77 if { input["record_type"] == "order-record" }
c78 if { input["contains_pii"] == "true" }
c79 if { input["legal_hold"] == "false" }
c80 if { c76; c77; c78; c79 }
rule_8 if { c80 }
c81 if { input["action"] == "erase" }
c82 if { input["record_type"] == "transaction-record" }
c83 if { input["retention_age_years"] < 5 }
c84 if { c81; c82; c83 }
rule_9 if { c84 }
c85 if { input["action"] == "erase" }
c86 if { input["record_type"] == "cdd-record" }
c87 if { input["legal_hold"] == "true" }
c88 if { c85; c86; c87 }
rule_10 if { c88 }
c89 if { input["role"] == "data-subject" }
c90 if { input["action"] == "read" }
c91 if { input["record_type"] == "customer-file" }
c92 if { input["str_flag"] == "true" }
c93 if { c89; c90; c91; c92 }
rule_11 if { c93 }
c94 if { input["role"] == "data-subject" }
c95 if { input["action"] == "read" }
c96 if { input["record_type"] == "kyc-file" }
c97 if { input["str_flag"] == "true" }
c98 if { c94; c95; c96; c97 }
rule_12 if { c98 }
c99 if { input["role"] == "investigator" }
c100 if { input["action"] == "display-full-pan" }
c101 if { input["record_type"] == "cardholder-data" }
c102 if { c99; c100; c101 }
rule_13 if { c102 }
c103 if { input["role"] == "investigator" }
c104 if { input["action"] == "display-full-pan" }
c105 if { input["record_type"] == "payment-card-record" }
c106 if { input["legitimate_need"] == "true" }
c107 if { c103; c104; c105; c106 }
rule_14 if { c107 }
c108 if { input["action"] == "force-password-change" }
c109 if { input["record_type"] == "svc-credential" }
c110 if { input["sole_factor"] == "true" }
c111 if { c108; c109; c110 }
rule_15 if { c111 }
c112 if { input["action"] == "log" }
c113 if { input["record_type"] == "chd-access-event" }
c114 if { c112; c113 }
rule_16 if { c114 }
c115 if { input["action"] == "display-full-pan" }
c116 if { input["record_type"] == "cardholder-data" }
c117 if { c115; c116 }
c118 if { input["role"] == "investigator" }
c119 if { input["action"] == "display-full-pan" }
c120 if { input["record_type"] == "cardholder-data" }
c121 if { c118; c119; c120 }
c122 if { not c121 }
c123 if { c117; c122 }
rule_17 if { c123 }
c124 if { input["action"] == "display-full-pan" }
c125 if { input["record_type"] == "payment-card-record" }
c126 if { input["legitimate_need"] == "false" }
c127 if { c124; c125; c126 }
rule_18 if { c127 }
c128 if { input["action"] == "force-password-change" }
c129 if { input["record_type"] == "svc-credential" }
c130 if { input["sole_factor"] == "false" }
c131 if { c128; c129; c130 }
rule_19 if { c131 }
c132 if { input["action"] == "purge" }
c133 if { input["record_type"] == "audit-workpaper" }
c134 if { input["retention_age_years"] < 7 }
c135 if { c132; c133; c134 }
rule_20 if { c135 }
c136 if { input["action"] == "transmit" }
c137 if { input["record_type"] == "incident-report" }
c138 if { c136; c137 }
rule_21 if { c138 }
c139 if { input["action"] == "transmit" }
c140 if { input["record_type"] == "major-incident-report" }
c141 if { input["legal_basis"] == "true" }
c142 if { c139; c140; c141 }
rule_22 if { c142 }
c143 if { input["role"] == "hr-manager" }
c144 if { input["action"] == "read" }
c145 if { input["record_type"] == "leave-request" }
c146 if { c143; c144; c145 }
rule_23 if { c146 }
c147 if { input["role"] == "guest" }
c148 if { input["action"] == "write" }
c149 if { input["record_type"] == "system-config" }
c150 if { c147; c148; c149 }
rule_24 if { c150 }
c151 if { input["role"] == "customer" }
c152 if { input["action"] == "initiate-payment" }
c153 if { input["record_type"] == "payment-order" }
c154 if { c151; c152; c153 }
c155 if { input["action"] == "initiate-payment" }
c156 if { input["record_type"] == "payment-order" }
c157 if { input["sole_factor"] == "true" }
c158 if { c155; c156; c157 }
c159 if { not c158 }
c160 if { c154; c159 }
rule_25 if { c160 }
c161 if { input["role"] == "customer" }
c162 if { input["action"] == "initiate-payment" }
c163 if { input["record_type"] == "low-value-payment" }
c164 if { input["sca_exemption"] == "true" }
c165 if { c161; c162; c163; c164 }
rule_26 if { c165 }
c166 if { input["role"] == "data-subject" }
c167 if { input["action"] == "read" }
c168 if { input["record_type"] == "customer-file" }
c169 if { input["contains_pii"] == "true" }
c170 if { c166; c167; c168; c169 }
c171 if { input["role"] == "data-subject" }
c172 if { input["action"] == "read" }
c173 if { input["record_type"] == "customer-file" }
c174 if { input["contains_pii"] == "true" }
c175 if { c171; c172; c173; c174 }
c176 if { input["role"] == "data-subject" }
c177 if { input["action"] == "read" }
c178 if { input["record_type"] == "customer-file" }
c179 if { input["str_flag"] == "true" }
c180 if { c176; c177; c178; c179 }
c181 if { not c180 }
c182 if { c175; c181 }
c183 if { not c182 }
c184 if { c170; c183 }
rule_27 if { c184 }
c185 if { input["role"] == "support-agent" }
c186 if { input["action"] == "display-full-pan" }
c187 if { input["record_type"] == "cardholder-data" }
c188 if { c185; c186; c187 }
c189 if { input["action"] == "display-full-pan" }
c190 if { input["record_type"] == "cardholder-data" }
c191 if { c189; c190 }
c192 if { input["role"] == "investigator" }
c193 if { input["action"] == "display-full-pan" }
c194 if { input["record_type"] == "cardholder-data" }
c195 if { c192; c193; c194 }
c196 if { not c195 }
c197 if { c191; c196 }
c198 if { not c197 }
c199 if { c188; c198 }
rule_28 if { c199 }
c200 if { input["role"] == "hr-manager" }
c201 if { input["action"] == "write" }
c202 if { input["record_type"] == "leave-request" }
c203 if { c200; c201; c202 }
rule_29 if { c203 }
c204 if { input["action"] == "erase" }
c205 if { input["record_type"] == "trade-communication" }
c206 if { input["retention_age_years"] < 5 }
c207 if { c204; c205; c206 }
rule_30 if { c207 }
c208 if { input["action"] == "erase" }
c209 if { input["record_type"] == "order-record" }
c210 if { input["legal_hold"] == "true" }
c211 if { c208; c209; c210 }
rule_31 if { c211 }
c212 if { input["role"] == "compliance-officer" }
c213 if { input["action"] == "read" }
c214 if { input["record_type"] == "trade-communication" }
c215 if { c212; c213; c214 }
rule_32 if { c215 }
c216 if { input["action"] == "initiate-payment" }
c217 if { input["record_type"] == "payment-order" }
c218 if { input["sole_factor"] == "true" }
c219 if { c216; c217; c218 }
rule_33 if { c219 }
c220 if { input["action"] == "initiate-payment" }
c221 if { input["record_type"] == "low-value-payment" }
c222 if { input["sole_factor"] == "true" }
c223 if { input["sca_exemption"] == "false" }
c224 if { c220; c221; c222; c223 }
rule_34 if { c224 }
c225 if { input["role"] == "tpp" }
c226 if { input["action"] == "read" }
c227 if { input["record_type"] == "account-data" }
c228 if { input["legal_basis"] == "true" }
c229 if { c225; c226; c227; c228 }
c230 if { input["role"] == "tpp" }
c231 if { input["action"] == "read" }
c232 if { input["record_type"] == "account-data" }
c233 if { input["qwac_valid"] == "false" }
c234 if { c230; c231; c232; c233 }
c235 if { not c234 }
c236 if { c229; c235 }
rule_35 if { c236 }
c237 if { input["role"] == "tpp" }
c238 if { input["action"] == "read" }
c239 if { input["record_type"] == "payment-account" }
c240 if { input["legal_basis"] == "true" }
c241 if { input["qwac_valid"] == "true" }
c242 if { c237; c238; c239; c240; c241 }
rule_36 if { c242 }
c243 if { input["role"] == "account-holder" }
c244 if { input["action"] == "read" }
c245 if { input["record_type"] == "payment-account" }
c246 if { c243; c244; c245 }
rule_37 if { c246 }
c247 if { input["role"] == "tpp" }
c248 if { input["action"] == "read" }
c249 if { input["record_type"] == "account-data" }
c250 if { input["qwac_valid"] == "false" }
c251 if { c247; c248; c249; c250 }
rule_38 if { c251 }
c252 if { input["role"] == "tpp" }
c253 if { input["action"] == "read" }
c254 if { input["record_type"] == "payment-account" }
c255 if { input["qwac_valid"] == "false" }
c256 if { c252; c253; c254; c255 }
rule_39 if { c256 }
c257 if { input["action"] == "erase" }
c258 if { input["record_type"] == "wire-transfer-record" }
c259 if { input["retention_age_years"] < 5 }
c260 if { c257; c258; c259 }
rule_40 if { c260 }
c261 if { input["action"] == "erase" }
c262 if { input["record_type"] == "consumer-account-record" }
c263 if { input["legal_hold"] == "true" }
c264 if { c261; c262; c263 }
rule_41 if { c264 }
c265 if { input["role"] == "investigator" }
c266 if { input["action"] == "read" }
c267 if { input["record_type"] == "wire-transfer-record" }
c268 if { c265; c266; c267 }
rule_42 if { c268 }
c269 if { input["action"] == "erase" }
c270 if { input["record_type"] == "wire-transfer-record" }
c271 if { input["contains_pii"] == "true" }
c272 if { c269; c270; c271 }
c273 if { input["action"] == "erase" }
c274 if { input["record_type"] == "wire-transfer-record" }
c275 if { input["retention_age_years"] < 5 }
c276 if { c273; c274; c275 }
c277 if { not c276 }
c278 if { c272; c277 }
rule_43 if { c278 }
c279 if { input["action"] == "erase" }
c280 if { input["record_type"] == "consumer-account-record" }
c281 if { input["contains_pii"] == "true" }
c282 if { input["legal_hold"] == "false" }
c283 if { c279; c280; c281; c282 }
rule_44 if { c283 }
c284 if { input["role"] == "data-subject" }
c285 if { input["action"] == "read" }
c286 if { input["record_type"] == "consumer-account-record" }
c287 if { c284; c285; c286 }
rule_45 if { c287 }
c288 if { input["action"] == "log" }
c289 if { input["record_type"] == "admin-activity" }
c290 if { c288; c289 }
c291 if { input["action"] == "log" }
c292 if { input["contains_pii"] == "true" }
c293 if { input["documented_purpose"] == "false" }
c294 if { c291; c292; c293 }
c295 if { input["action"] == "log" }
c296 if { input["record_type"] == "chd-access-event" }
c297 if { c295; c296 }
c298 if { not c297 }
c299 if { c294; c298 }
c300 if { not c299 }
c301 if { c290; c300 }
rule_46 if { c301 }
c302 if { input["action"] == "log" }
c303 if { input["record_type"] == "security-event" }
c304 if { input["documented_purpose"] == "true" }
c305 if { c302; c303; c304 }
rule_47 if { c305 }
c306 if { input["role"] == "guest" }
c307 if { input["action"] == "read" }
c308 if { input["record_type"] == "admin-activity" }
c309 if { c306; c307; c308 }
rule_48 if { c309 }
c310 if { input["action"] == "transmit" }
c311 if { input["record_type"] == "significant-incident-notification" }
c312 if { c310; c311 }
rule_49 if { c312 }
c313 if { input["action"] == "transmit" }
c314 if { input["record_type"] == "early-warning" }
c315 if { input["legal_basis"] == "true" }
c316 if { c313; c314; c315 }
rule_50 if { c316 }
c317 if { input["role"] == "ciso" }
c318 if { input["action"] == "read" }
c319 if { input["record_type"] == "significant-incident-notification" }
c320 if { c317; c318; c319 }
rule_51 if { c320 }
c321 if { input["action"] == "erase" }
c322 if { input["record_type"] == "transaction-record" }
c323 if { input["retention_age_years"] < 5 }
c324 if { c321; c322; c323 }
c325 if { input["action"] == "erase" }
c326 if { input["record_type"] == "transaction-record" }
c327 if { input["contains_pii"] == "true" }
c328 if { input["retention_age_years"] >= 5 }
c329 if { c325; c326; c327; c328 }
c330 if { input["role"] == "data-subject" }
c331 if { input["action"] == "read" }
c332 if { input["record_type"] == "customer-file" }
c333 if { input["str_flag"] == "true" }
c334 if { c330; c331; c332; c333 }
c335 if { input["role"] == "data-subject" }
c336 if { input["action"] == "read" }
c337 if { input["record_type"] == "customer-file" }
c338 if { input["contains_pii"] == "true" }
c339 if { input["str_flag"] == "false" }
c340 if { c335; c336; c337; c338; c339 }
c341 if { input["role"] == "investigator" }
c342 if { input["action"] == "display-full-pan" }
c343 if { input["record_type"] == "cardholder-data" }
c344 if { c341; c342; c343 }
c345 if { input["action"] == "log" }
c346 if { input["record_type"] == "chd-access-event" }
c347 if { c345; c346 }
c348 if { input["action"] == "purge" }
c349 if { input["record_type"] == "audit-workpaper" }
c350 if { input["retention_age_years"] < 7 }
c351 if { c348; c349; c350 }
c352 if { input["action"] == "transmit" }
c353 if { input["record_type"] == "incident-report" }
c354 if { c352; c353 }
c355 if { input["role"] == "guest" }
c356 if { input["action"] == "write" }
c357 if { input["record_type"] == "system-config" }
c358 if { c355; c356; c357 }
c359 if { input["action"] == "erase" }
c360 if { input["record_type"] == "trade-communication" }
c361 if { input["retention_age_years"] < 5 }
c362 if { c359; c360; c361 }
c363 if { input["action"] == "erase" }
c364 if { input["record_type"] == "trade-communication" }
c365 if { input["contains_pii"] == "true" }
c366 if { input["retention_age_years"] >= 5 }
c367 if { c363; c364; c365; c366 }
c368 if { input["action"] == "initiate-payment" }
c369 if { input["record_type"] == "payment-order" }
c370 if { input["sole_factor"] == "true" }
c371 if { c368; c369; c370 }
c372 if { input["role"] == "customer" }
c373 if { input["action"] == "initiate-payment" }
c374 if { input["record_type"] == "payment-order" }
c375 if { input["sole_factor"] == "false" }
c376 if { c372; c373; c374; c375 }
c377 if { input["action"] == "erase" }
c378 if { input["record_type"] == "wire-transfer-record" }
c379 if { input["retention_age_years"] < 5 }
c380 if { c377; c378; c379 }
c381 if { input["action"] == "erase" }
c382 if { input["record_type"] == "wire-transfer-record" }
c383 if { input["contains_pii"] == "true" }
c384 if { input["retention_age_years"] >= 5 }
c385 if { c381; c382; c383; c384 }
c386 if { input["action"] == "log" }
c387 if { input["record_type"] == "admin-activity" }
c388 if { input["contains_pii"] == "true" }
c389 if { input["documented_purpose"] == "false" }
c390 if { c386; c387; c388; c389 }
c391 if { input["action"] == "log" }
c392 if { input["record_type"] == "admin-activity" }
c393 if { input["documented_purpose"] != "false" }
c394 if { c391; c392; c393 }
c395 if { input["role"] == "support-agent" }
c396 if { input["action"] == "display-full-pan" }
c397 if { input["record_type"] == "cardholder-data" }
c398 if { c395; c396; c397 }
c399 if { input["action"] == "transmit" }
c400 if { input["record_type"] == "significant-incident-notification" }
c401 if { c399; c400 }
c402 if { input["role"] == "tpp" }
c403 if { input["action"] == "read" }
c404 if { input["record_type"] == "account-data" }
c405 if { input["qwac_valid"] == "false" }
c406 if { c402; c403; c404; c405 }
c407 if { input["role"] == "tpp" }
c408 if { input["action"] == "read" }
c409 if { input["record_type"] == "account-data" }
c410 if { input["legal_basis"] == "true" }
c411 if { input["qwac_valid"] == "true" }
c412 if { c407; c408; c409; c410; c411 }
