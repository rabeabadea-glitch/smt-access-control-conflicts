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
c185 if { input["role"] == "hr-manager" }
c186 if { input["action"] == "write" }
c187 if { input["record_type"] == "leave-request" }
c188 if { c185; c186; c187 }
rule_28 if { c188 }
c189 if { input["action"] == "erase" }
c190 if { input["record_type"] == "trade-communication" }
c191 if { input["retention_age_years"] < 5 }
c192 if { c189; c190; c191 }
rule_29 if { c192 }
c193 if { input["action"] == "erase" }
c194 if { input["record_type"] == "order-record" }
c195 if { input["legal_hold"] == "true" }
c196 if { c193; c194; c195 }
rule_30 if { c196 }
c197 if { input["role"] == "compliance-officer" }
c198 if { input["action"] == "read" }
c199 if { input["record_type"] == "trade-communication" }
c200 if { c197; c198; c199 }
rule_31 if { c200 }
c201 if { input["action"] == "initiate-payment" }
c202 if { input["record_type"] == "payment-order" }
c203 if { input["sole_factor"] == "true" }
c204 if { c201; c202; c203 }
rule_32 if { c204 }
c205 if { input["action"] == "initiate-payment" }
c206 if { input["record_type"] == "low-value-payment" }
c207 if { input["sole_factor"] == "true" }
c208 if { input["sca_exemption"] == "false" }
c209 if { c205; c206; c207; c208 }
rule_33 if { c209 }
c210 if { input["role"] == "tpp" }
c211 if { input["action"] == "read" }
c212 if { input["record_type"] == "account-data" }
c213 if { input["legal_basis"] == "true" }
c214 if { c210; c211; c212; c213 }
c215 if { input["role"] == "tpp" }
c216 if { input["action"] == "read" }
c217 if { input["record_type"] == "account-data" }
c218 if { input["qwac_valid"] == "false" }
c219 if { c215; c216; c217; c218 }
c220 if { not c219 }
c221 if { c214; c220 }
rule_34 if { c221 }
c222 if { input["role"] == "tpp" }
c223 if { input["action"] == "read" }
c224 if { input["record_type"] == "payment-account" }
c225 if { input["legal_basis"] == "true" }
c226 if { input["qwac_valid"] == "true" }
c227 if { c222; c223; c224; c225; c226 }
rule_35 if { c227 }
c228 if { input["role"] == "account-holder" }
c229 if { input["action"] == "read" }
c230 if { input["record_type"] == "payment-account" }
c231 if { c228; c229; c230 }
rule_36 if { c231 }
c232 if { input["role"] == "tpp" }
c233 if { input["action"] == "read" }
c234 if { input["record_type"] == "account-data" }
c235 if { input["qwac_valid"] == "false" }
c236 if { c232; c233; c234; c235 }
rule_37 if { c236 }
c237 if { input["role"] == "tpp" }
c238 if { input["action"] == "read" }
c239 if { input["record_type"] == "payment-account" }
c240 if { input["qwac_valid"] == "false" }
c241 if { c237; c238; c239; c240 }
rule_38 if { c241 }
c242 if { input["action"] == "erase" }
c243 if { input["record_type"] == "wire-transfer-record" }
c244 if { input["retention_age_years"] < 5 }
c245 if { c242; c243; c244 }
rule_39 if { c245 }
c246 if { input["action"] == "erase" }
c247 if { input["record_type"] == "consumer-account-record" }
c248 if { input["legal_hold"] == "true" }
c249 if { c246; c247; c248 }
rule_40 if { c249 }
c250 if { input["role"] == "investigator" }
c251 if { input["action"] == "read" }
c252 if { input["record_type"] == "wire-transfer-record" }
c253 if { c250; c251; c252 }
rule_41 if { c253 }
c254 if { input["action"] == "erase" }
c255 if { input["record_type"] == "wire-transfer-record" }
c256 if { input["contains_pii"] == "true" }
c257 if { c254; c255; c256 }
c258 if { input["action"] == "erase" }
c259 if { input["record_type"] == "wire-transfer-record" }
c260 if { input["retention_age_years"] < 5 }
c261 if { c258; c259; c260 }
c262 if { not c261 }
c263 if { c257; c262 }
rule_42 if { c263 }
c264 if { input["action"] == "erase" }
c265 if { input["record_type"] == "consumer-account-record" }
c266 if { input["contains_pii"] == "true" }
c267 if { input["legal_hold"] == "false" }
c268 if { c264; c265; c266; c267 }
rule_43 if { c268 }
c269 if { input["role"] == "data-subject" }
c270 if { input["action"] == "read" }
c271 if { input["record_type"] == "consumer-account-record" }
c272 if { c269; c270; c271 }
rule_44 if { c272 }
c273 if { input["action"] == "log" }
c274 if { input["record_type"] == "admin-activity" }
c275 if { c273; c274 }
c276 if { input["action"] == "log" }
c277 if { input["contains_pii"] == "true" }
c278 if { input["documented_purpose"] == "false" }
c279 if { c276; c277; c278 }
c280 if { input["action"] == "log" }
c281 if { input["record_type"] == "chd-access-event" }
c282 if { c280; c281 }
c283 if { not c282 }
c284 if { c279; c283 }
c285 if { not c284 }
c286 if { c275; c285 }
rule_45 if { c286 }
c287 if { input["action"] == "log" }
c288 if { input["record_type"] == "security-event" }
c289 if { input["documented_purpose"] == "true" }
c290 if { c287; c288; c289 }
rule_46 if { c290 }
c291 if { input["role"] == "guest" }
c292 if { input["action"] == "read" }
c293 if { input["record_type"] == "admin-activity" }
c294 if { c291; c292; c293 }
rule_47 if { c294 }
c295 if { input["action"] == "transmit" }
c296 if { input["record_type"] == "significant-incident-notification" }
c297 if { c295; c296 }
rule_48 if { c297 }
c298 if { input["action"] == "transmit" }
c299 if { input["record_type"] == "early-warning" }
c300 if { input["legal_basis"] == "true" }
c301 if { c298; c299; c300 }
rule_49 if { c301 }
c302 if { input["role"] == "ciso" }
c303 if { input["action"] == "read" }
c304 if { input["record_type"] == "significant-incident-notification" }
c305 if { c302; c303; c304 }
rule_50 if { c305 }
c306 if { input["action"] == "erase" }
c307 if { input["record_type"] == "transaction-record" }
c308 if { input["retention_age_years"] < 5 }
c309 if { c306; c307; c308 }
c310 if { input["action"] == "erase" }
c311 if { input["record_type"] == "transaction-record" }
c312 if { input["contains_pii"] == "true" }
c313 if { input["retention_age_years"] >= 5 }
c314 if { c310; c311; c312; c313 }
c315 if { input["role"] == "data-subject" }
c316 if { input["action"] == "read" }
c317 if { input["record_type"] == "customer-file" }
c318 if { input["str_flag"] == "true" }
c319 if { c315; c316; c317; c318 }
c320 if { input["role"] == "data-subject" }
c321 if { input["action"] == "read" }
c322 if { input["record_type"] == "customer-file" }
c323 if { input["contains_pii"] == "true" }
c324 if { input["str_flag"] == "false" }
c325 if { c320; c321; c322; c323; c324 }
c326 if { input["role"] == "investigator" }
c327 if { input["action"] == "display-full-pan" }
c328 if { input["record_type"] == "cardholder-data" }
c329 if { c326; c327; c328 }
c330 if { input["action"] == "log" }
c331 if { input["record_type"] == "chd-access-event" }
c332 if { c330; c331 }
c333 if { input["action"] == "purge" }
c334 if { input["record_type"] == "audit-workpaper" }
c335 if { input["retention_age_years"] < 7 }
c336 if { c333; c334; c335 }
c337 if { input["action"] == "transmit" }
c338 if { input["record_type"] == "incident-report" }
c339 if { c337; c338 }
c340 if { input["role"] == "guest" }
c341 if { input["action"] == "write" }
c342 if { input["record_type"] == "system-config" }
c343 if { c340; c341; c342 }
c344 if { input["action"] == "erase" }
c345 if { input["record_type"] == "trade-communication" }
c346 if { input["retention_age_years"] < 5 }
c347 if { c344; c345; c346 }
c348 if { input["action"] == "erase" }
c349 if { input["record_type"] == "trade-communication" }
c350 if { input["contains_pii"] == "true" }
c351 if { input["retention_age_years"] >= 5 }
c352 if { c348; c349; c350; c351 }
c353 if { input["action"] == "initiate-payment" }
c354 if { input["record_type"] == "payment-order" }
c355 if { input["sole_factor"] == "true" }
c356 if { c353; c354; c355 }
c357 if { input["role"] == "customer" }
c358 if { input["action"] == "initiate-payment" }
c359 if { input["record_type"] == "payment-order" }
c360 if { input["sole_factor"] == "false" }
c361 if { c357; c358; c359; c360 }
c362 if { input["action"] == "erase" }
c363 if { input["record_type"] == "wire-transfer-record" }
c364 if { input["retention_age_years"] < 5 }
c365 if { c362; c363; c364 }
c366 if { input["action"] == "erase" }
c367 if { input["record_type"] == "wire-transfer-record" }
c368 if { input["contains_pii"] == "true" }
c369 if { input["retention_age_years"] >= 5 }
c370 if { c366; c367; c368; c369 }
c371 if { input["action"] == "log" }
c372 if { input["record_type"] == "admin-activity" }
c373 if { input["contains_pii"] == "true" }
c374 if { input["documented_purpose"] == "false" }
c375 if { c371; c372; c373; c374 }
c376 if { input["action"] == "log" }
c377 if { input["record_type"] == "admin-activity" }
c378 if { input["documented_purpose"] != "false" }
c379 if { c376; c377; c378 }
c380 if { input["role"] == "support-agent" }
c381 if { input["action"] == "display-full-pan" }
c382 if { input["record_type"] == "cardholder-data" }
c383 if { c380; c381; c382 }
c384 if { input["action"] == "transmit" }
c385 if { input["record_type"] == "significant-incident-notification" }
c386 if { c384; c385 }
c387 if { input["role"] == "tpp" }
c388 if { input["action"] == "read" }
c389 if { input["record_type"] == "account-data" }
c390 if { input["qwac_valid"] == "false" }
c391 if { c387; c388; c389; c390 }
c392 if { input["role"] == "tpp" }
c393 if { input["action"] == "read" }
c394 if { input["record_type"] == "account-data" }
c395 if { input["legal_basis"] == "true" }
c396 if { input["qwac_valid"] == "true" }
c397 if { c392; c393; c394; c395; c396 }
