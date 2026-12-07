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
c109 if { input["record_type"] == "credential" }
c110 if { input["password_age_days"] > 90 }
c111 if { c108; c109; c110 }
rule_15 if { c111 }
c112 if { input["action"] == "force-password-change" }
c113 if { input["record_type"] == "svc-credential" }
c114 if { input["sole_factor"] == "true" }
c115 if { c112; c113; c114 }
rule_16 if { c115 }
c116 if { input["action"] == "log" }
c117 if { input["record_type"] == "chd-access-event" }
c118 if { c116; c117 }
rule_17 if { c118 }
c119 if { input["action"] == "display-full-pan" }
c120 if { input["record_type"] == "cardholder-data" }
c121 if { c119; c120 }
c122 if { input["role"] == "investigator" }
c123 if { input["action"] == "display-full-pan" }
c124 if { input["record_type"] == "cardholder-data" }
c125 if { c122; c123; c124 }
c126 if { not c125 }
c127 if { c121; c126 }
rule_18 if { c127 }
c128 if { input["action"] == "display-full-pan" }
c129 if { input["record_type"] == "payment-card-record" }
c130 if { input["legitimate_need"] == "false" }
c131 if { c128; c129; c130 }
rule_19 if { c131 }
c132 if { input["action"] == "force-password-change" }
c133 if { input["record_type"] == "credential" }
c134 if { input["compromise_evidence"] == "false" }
c135 if { c132; c133; c134 }
rule_20 if { c135 }
c136 if { input["action"] == "force-password-change" }
c137 if { input["record_type"] == "svc-credential" }
c138 if { input["sole_factor"] == "false" }
c139 if { c136; c137; c138 }
rule_21 if { c139 }
c140 if { input["action"] == "purge" }
c141 if { input["record_type"] == "audit-workpaper" }
c142 if { input["retention_age_years"] < 7 }
c143 if { c140; c141; c142 }
rule_22 if { c143 }
c144 if { input["action"] == "transmit" }
c145 if { input["record_type"] == "incident-report" }
c146 if { c144; c145 }
rule_23 if { c146 }
c147 if { input["action"] == "transmit" }
c148 if { input["record_type"] == "major-incident-report" }
c149 if { input["legal_basis"] == "true" }
c150 if { c147; c148; c149 }
rule_24 if { c150 }
c151 if { input["role"] == "hr-manager" }
c152 if { input["action"] == "read" }
c153 if { input["record_type"] == "leave-request" }
c154 if { c151; c152; c153 }
rule_25 if { c154 }
c155 if { input["role"] == "guest" }
c156 if { input["action"] == "write" }
c157 if { input["record_type"] == "system-config" }
c158 if { c155; c156; c157 }
rule_26 if { c158 }
c159 if { input["role"] == "customer" }
c160 if { input["action"] == "initiate-payment" }
c161 if { input["record_type"] == "payment-order" }
c162 if { c159; c160; c161 }
c163 if { input["action"] == "initiate-payment" }
c164 if { input["record_type"] == "payment-order" }
c165 if { input["sole_factor"] == "true" }
c166 if { c163; c164; c165 }
c167 if { not c166 }
c168 if { c162; c167 }
rule_27 if { c168 }
c169 if { input["role"] == "customer" }
c170 if { input["action"] == "initiate-payment" }
c171 if { input["record_type"] == "low-value-payment" }
c172 if { input["sca_exemption"] == "true" }
c173 if { c169; c170; c171; c172 }
rule_28 if { c173 }
c174 if { input["role"] == "data-subject" }
c175 if { input["action"] == "read" }
c176 if { input["record_type"] == "customer-file" }
c177 if { input["contains_pii"] == "true" }
c178 if { c174; c175; c176; c177 }
c179 if { input["role"] == "data-subject" }
c180 if { input["action"] == "read" }
c181 if { input["record_type"] == "customer-file" }
c182 if { input["contains_pii"] == "true" }
c183 if { c179; c180; c181; c182 }
c184 if { input["role"] == "data-subject" }
c185 if { input["action"] == "read" }
c186 if { input["record_type"] == "customer-file" }
c187 if { input["str_flag"] == "true" }
c188 if { c184; c185; c186; c187 }
c189 if { not c188 }
c190 if { c183; c189 }
c191 if { not c190 }
c192 if { c178; c191 }
rule_29 if { c192 }
c193 if { input["role"] == "support-agent" }
c194 if { input["action"] == "display-full-pan" }
c195 if { input["record_type"] == "cardholder-data" }
c196 if { c193; c194; c195 }
c197 if { input["action"] == "display-full-pan" }
c198 if { input["record_type"] == "cardholder-data" }
c199 if { c197; c198 }
c200 if { input["role"] == "investigator" }
c201 if { input["action"] == "display-full-pan" }
c202 if { input["record_type"] == "cardholder-data" }
c203 if { c200; c201; c202 }
c204 if { not c203 }
c205 if { c199; c204 }
c206 if { not c205 }
c207 if { c196; c206 }
rule_30 if { c207 }
c208 if { input["role"] == "hr-manager" }
c209 if { input["action"] == "write" }
c210 if { input["record_type"] == "leave-request" }
c211 if { c208; c209; c210 }
rule_31 if { c211 }
c212 if { input["action"] == "erase" }
c213 if { input["record_type"] == "trade-communication" }
c214 if { input["retention_age_years"] < 5 }
c215 if { c212; c213; c214 }
rule_32 if { c215 }
c216 if { input["action"] == "erase" }
c217 if { input["record_type"] == "order-record" }
c218 if { input["legal_hold"] == "true" }
c219 if { c216; c217; c218 }
rule_33 if { c219 }
c220 if { input["role"] == "compliance-officer" }
c221 if { input["action"] == "read" }
c222 if { input["record_type"] == "trade-communication" }
c223 if { c220; c221; c222 }
rule_34 if { c223 }
c224 if { input["action"] == "initiate-payment" }
c225 if { input["record_type"] == "payment-order" }
c226 if { input["sole_factor"] == "true" }
c227 if { c224; c225; c226 }
rule_35 if { c227 }
c228 if { input["action"] == "initiate-payment" }
c229 if { input["record_type"] == "low-value-payment" }
c230 if { input["sole_factor"] == "true" }
c231 if { input["sca_exemption"] == "false" }
c232 if { c228; c229; c230; c231 }
rule_36 if { c232 }
c233 if { input["role"] == "tpp" }
c234 if { input["action"] == "read" }
c235 if { input["record_type"] == "account-data" }
c236 if { input["legal_basis"] == "true" }
c237 if { c233; c234; c235; c236 }
c238 if { input["role"] == "tpp" }
c239 if { input["action"] == "read" }
c240 if { input["record_type"] == "account-data" }
c241 if { input["qwac_valid"] == "false" }
c242 if { c238; c239; c240; c241 }
c243 if { not c242 }
c244 if { c237; c243 }
rule_37 if { c244 }
c245 if { input["role"] == "tpp" }
c246 if { input["action"] == "read" }
c247 if { input["record_type"] == "payment-account" }
c248 if { input["legal_basis"] == "true" }
c249 if { input["qwac_valid"] == "true" }
c250 if { c245; c246; c247; c248; c249 }
rule_38 if { c250 }
c251 if { input["role"] == "account-holder" }
c252 if { input["action"] == "read" }
c253 if { input["record_type"] == "payment-account" }
c254 if { c251; c252; c253 }
rule_39 if { c254 }
c255 if { input["role"] == "tpp" }
c256 if { input["action"] == "read" }
c257 if { input["record_type"] == "account-data" }
c258 if { input["qwac_valid"] == "false" }
c259 if { c255; c256; c257; c258 }
rule_40 if { c259 }
c260 if { input["role"] == "tpp" }
c261 if { input["action"] == "read" }
c262 if { input["record_type"] == "payment-account" }
c263 if { input["qwac_valid"] == "false" }
c264 if { c260; c261; c262; c263 }
rule_41 if { c264 }
c265 if { input["action"] == "erase" }
c266 if { input["record_type"] == "wire-transfer-record" }
c267 if { input["retention_age_years"] < 5 }
c268 if { c265; c266; c267 }
rule_42 if { c268 }
c269 if { input["action"] == "erase" }
c270 if { input["record_type"] == "consumer-account-record" }
c271 if { input["legal_hold"] == "true" }
c272 if { c269; c270; c271 }
rule_43 if { c272 }
c273 if { input["role"] == "investigator" }
c274 if { input["action"] == "read" }
c275 if { input["record_type"] == "wire-transfer-record" }
c276 if { c273; c274; c275 }
rule_44 if { c276 }
c277 if { input["action"] == "erase" }
c278 if { input["record_type"] == "wire-transfer-record" }
c279 if { input["contains_pii"] == "true" }
c280 if { c277; c278; c279 }
c281 if { input["action"] == "erase" }
c282 if { input["record_type"] == "wire-transfer-record" }
c283 if { input["retention_age_years"] < 5 }
c284 if { c281; c282; c283 }
c285 if { not c284 }
c286 if { c280; c285 }
rule_45 if { c286 }
c287 if { input["action"] == "erase" }
c288 if { input["record_type"] == "consumer-account-record" }
c289 if { input["contains_pii"] == "true" }
c290 if { input["legal_hold"] == "false" }
c291 if { c287; c288; c289; c290 }
rule_46 if { c291 }
c292 if { input["role"] == "data-subject" }
c293 if { input["action"] == "read" }
c294 if { input["record_type"] == "consumer-account-record" }
c295 if { c292; c293; c294 }
rule_47 if { c295 }
c296 if { input["action"] == "log" }
c297 if { input["record_type"] == "admin-activity" }
c298 if { c296; c297 }
c299 if { input["action"] == "log" }
c300 if { input["contains_pii"] == "true" }
c301 if { input["documented_purpose"] == "false" }
c302 if { c299; c300; c301 }
c303 if { input["action"] == "log" }
c304 if { input["record_type"] == "chd-access-event" }
c305 if { c303; c304 }
c306 if { not c305 }
c307 if { c302; c306 }
c308 if { not c307 }
c309 if { c298; c308 }
rule_48 if { c309 }
c310 if { input["action"] == "log" }
c311 if { input["record_type"] == "security-event" }
c312 if { input["documented_purpose"] == "true" }
c313 if { c310; c311; c312 }
rule_49 if { c313 }
c314 if { input["role"] == "guest" }
c315 if { input["action"] == "read" }
c316 if { input["record_type"] == "admin-activity" }
c317 if { c314; c315; c316 }
rule_50 if { c317 }
c318 if { input["action"] == "transmit" }
c319 if { input["record_type"] == "significant-incident-notification" }
c320 if { c318; c319 }
rule_51 if { c320 }
c321 if { input["action"] == "transmit" }
c322 if { input["record_type"] == "early-warning" }
c323 if { input["legal_basis"] == "true" }
c324 if { c321; c322; c323 }
rule_52 if { c324 }
c325 if { input["role"] == "ciso" }
c326 if { input["action"] == "read" }
c327 if { input["record_type"] == "significant-incident-notification" }
c328 if { c325; c326; c327 }
rule_53 if { c328 }
c329 if { input["action"] == "erase" }
c330 if { input["record_type"] == "transaction-record" }
c331 if { input["retention_age_years"] < 5 }
c332 if { c329; c330; c331 }
c333 if { input["action"] == "erase" }
c334 if { input["record_type"] == "transaction-record" }
c335 if { input["contains_pii"] == "true" }
c336 if { input["retention_age_years"] >= 5 }
c337 if { c333; c334; c335; c336 }
c338 if { input["role"] == "data-subject" }
c339 if { input["action"] == "read" }
c340 if { input["record_type"] == "customer-file" }
c341 if { input["str_flag"] == "true" }
c342 if { c338; c339; c340; c341 }
c343 if { input["role"] == "data-subject" }
c344 if { input["action"] == "read" }
c345 if { input["record_type"] == "customer-file" }
c346 if { input["contains_pii"] == "true" }
c347 if { input["str_flag"] == "false" }
c348 if { c343; c344; c345; c346; c347 }
c349 if { input["role"] == "investigator" }
c350 if { input["action"] == "display-full-pan" }
c351 if { input["record_type"] == "cardholder-data" }
c352 if { c349; c350; c351 }
c353 if { input["action"] == "log" }
c354 if { input["record_type"] == "chd-access-event" }
c355 if { c353; c354 }
c356 if { input["action"] == "purge" }
c357 if { input["record_type"] == "audit-workpaper" }
c358 if { input["retention_age_years"] < 7 }
c359 if { c356; c357; c358 }
c360 if { input["action"] == "transmit" }
c361 if { input["record_type"] == "incident-report" }
c362 if { c360; c361 }
c363 if { input["role"] == "guest" }
c364 if { input["action"] == "write" }
c365 if { input["record_type"] == "system-config" }
c366 if { c363; c364; c365 }
c367 if { input["action"] == "erase" }
c368 if { input["record_type"] == "trade-communication" }
c369 if { input["retention_age_years"] < 5 }
c370 if { c367; c368; c369 }
c371 if { input["action"] == "erase" }
c372 if { input["record_type"] == "trade-communication" }
c373 if { input["contains_pii"] == "true" }
c374 if { input["retention_age_years"] >= 5 }
c375 if { c371; c372; c373; c374 }
c376 if { input["action"] == "initiate-payment" }
c377 if { input["record_type"] == "payment-order" }
c378 if { input["sole_factor"] == "true" }
c379 if { c376; c377; c378 }
c380 if { input["role"] == "customer" }
c381 if { input["action"] == "initiate-payment" }
c382 if { input["record_type"] == "payment-order" }
c383 if { input["sole_factor"] == "false" }
c384 if { c380; c381; c382; c383 }
c385 if { input["action"] == "erase" }
c386 if { input["record_type"] == "wire-transfer-record" }
c387 if { input["retention_age_years"] < 5 }
c388 if { c385; c386; c387 }
c389 if { input["action"] == "erase" }
c390 if { input["record_type"] == "wire-transfer-record" }
c391 if { input["contains_pii"] == "true" }
c392 if { input["retention_age_years"] >= 5 }
c393 if { c389; c390; c391; c392 }
c394 if { input["action"] == "log" }
c395 if { input["record_type"] == "admin-activity" }
c396 if { input["contains_pii"] == "true" }
c397 if { input["documented_purpose"] == "false" }
c398 if { c394; c395; c396; c397 }
c399 if { input["action"] == "log" }
c400 if { input["record_type"] == "admin-activity" }
c401 if { input["documented_purpose"] != "false" }
c402 if { c399; c400; c401 }
c403 if { input["role"] == "support-agent" }
c404 if { input["action"] == "display-full-pan" }
c405 if { input["record_type"] == "cardholder-data" }
c406 if { c403; c404; c405 }
c407 if { input["action"] == "transmit" }
c408 if { input["record_type"] == "significant-incident-notification" }
c409 if { c407; c408 }
c410 if { input["role"] == "tpp" }
c411 if { input["action"] == "read" }
c412 if { input["record_type"] == "account-data" }
c413 if { input["qwac_valid"] == "false" }
c414 if { c410; c411; c412; c413 }
c415 if { input["role"] == "tpp" }
c416 if { input["action"] == "read" }
c417 if { input["record_type"] == "account-data" }
c418 if { input["legal_basis"] == "true" }
c419 if { input["qwac_valid"] == "true" }
c420 if { c415; c416; c417; c418; c419 }
