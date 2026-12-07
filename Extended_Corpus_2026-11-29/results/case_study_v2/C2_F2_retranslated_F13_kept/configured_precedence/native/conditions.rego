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
c9 if { input["action"] == "erase" }
c10 if { input["record_type"] == "cdd-record" }
c11 if { input["legal_hold"] == "true" }
c12 if { c9; c10; c11 }
c13 if { input["role"] == "data-subject" }
c14 if { input["action"] == "read" }
c15 if { input["record_type"] == "customer-file" }
c16 if { input["str_flag"] == "true" }
c17 if { c13; c14; c15; c16 }
c18 if { input["role"] == "data-subject" }
c19 if { input["action"] == "read" }
c20 if { input["record_type"] == "kyc-file" }
c21 if { input["str_flag"] == "true" }
c22 if { c18; c19; c20; c21 }
c23 if { input["role"] == "investigator" }
c24 if { input["action"] == "display-full-pan" }
c25 if { input["record_type"] == "cardholder-data" }
c26 if { c23; c24; c25 }
c27 if { input["role"] == "investigator" }
c28 if { input["action"] == "display-full-pan" }
c29 if { input["record_type"] == "payment-card-record" }
c30 if { input["legitimate_need"] == "true" }
c31 if { c27; c28; c29; c30 }
c32 if { input["action"] == "force-password-change" }
c33 if { input["record_type"] == "svc-credential" }
c34 if { input["sole_factor"] == "true" }
c35 if { c32; c33; c34 }
c36 if { input["action"] == "log" }
c37 if { input["record_type"] == "chd-access-event" }
c38 if { c36; c37 }
c39 if { input["action"] == "display-full-pan" }
c40 if { input["record_type"] == "cardholder-data" }
c41 if { c39; c40 }
c42 if { input["action"] == "display-full-pan" }
c43 if { input["record_type"] == "payment-card-record" }
c44 if { input["legitimate_need"] == "false" }
c45 if { c42; c43; c44 }
c46 if { input["action"] == "purge" }
c47 if { input["record_type"] == "audit-workpaper" }
c48 if { input["retention_age_years"] < 7 }
c49 if { c46; c47; c48 }
c50 if { input["action"] == "transmit" }
c51 if { input["record_type"] == "incident-report" }
c52 if { c50; c51 }
c53 if { input["action"] == "transmit" }
c54 if { input["record_type"] == "major-incident-report" }
c55 if { input["legal_basis"] == "true" }
c56 if { c53; c54; c55 }
c57 if { input["action"] == "erase" }
c58 if { input["record_type"] == "trade-communication" }
c59 if { input["retention_age_years"] < 5 }
c60 if { c57; c58; c59 }
c61 if { input["action"] == "erase" }
c62 if { input["record_type"] == "order-record" }
c63 if { input["legal_hold"] == "true" }
c64 if { c61; c62; c63 }
c65 if { input["role"] == "compliance-officer" }
c66 if { input["action"] == "read" }
c67 if { input["record_type"] == "trade-communication" }
c68 if { c65; c66; c67 }
c69 if { input["action"] == "transmit" }
c70 if { input["record_type"] == "significant-incident-notification" }
c71 if { c69; c70 }
c72 if { input["action"] == "transmit" }
c73 if { input["record_type"] == "early-warning" }
c74 if { input["legal_basis"] == "true" }
c75 if { c72; c73; c74 }
c76 if { input["role"] == "ciso" }
c77 if { input["action"] == "read" }
c78 if { input["record_type"] == "significant-incident-notification" }
c79 if { c76; c77; c78 }
c80 if { c8 }
c80 if { c12 }
c80 if { c17 }
c80 if { c22 }
c80 if { c26 }
c80 if { c31 }
c80 if { c35 }
c80 if { c38 }
c80 if { c41 }
c80 if { c45 }
c80 if { c49 }
c80 if { c52 }
c80 if { c56 }
c80 if { c60 }
c80 if { c64 }
c80 if { c68 }
c80 if { c71 }
c80 if { c75 }
c80 if { c79 }
c81 if { not c80 }
c82 if { c4; c81 }
rule_0 if { c82 }
c83 if { input["action"] == "erase" }
c84 if { input["record_type"] == "cdd-record" }
c85 if { input["contains_pii"] == "true" }
c86 if { input["legal_hold"] == "false" }
c87 if { c83; c84; c85; c86 }
c88 if { input["action"] == "erase" }
c89 if { input["record_type"] == "transaction-record" }
c90 if { input["retention_age_years"] < 5 }
c91 if { c88; c89; c90 }
c92 if { input["action"] == "erase" }
c93 if { input["record_type"] == "cdd-record" }
c94 if { input["legal_hold"] == "true" }
c95 if { c92; c93; c94 }
c96 if { input["role"] == "data-subject" }
c97 if { input["action"] == "read" }
c98 if { input["record_type"] == "customer-file" }
c99 if { input["str_flag"] == "true" }
c100 if { c96; c97; c98; c99 }
c101 if { input["role"] == "data-subject" }
c102 if { input["action"] == "read" }
c103 if { input["record_type"] == "kyc-file" }
c104 if { input["str_flag"] == "true" }
c105 if { c101; c102; c103; c104 }
c106 if { input["role"] == "investigator" }
c107 if { input["action"] == "display-full-pan" }
c108 if { input["record_type"] == "cardholder-data" }
c109 if { c106; c107; c108 }
c110 if { input["role"] == "investigator" }
c111 if { input["action"] == "display-full-pan" }
c112 if { input["record_type"] == "payment-card-record" }
c113 if { input["legitimate_need"] == "true" }
c114 if { c110; c111; c112; c113 }
c115 if { input["action"] == "force-password-change" }
c116 if { input["record_type"] == "svc-credential" }
c117 if { input["sole_factor"] == "true" }
c118 if { c115; c116; c117 }
c119 if { input["action"] == "log" }
c120 if { input["record_type"] == "chd-access-event" }
c121 if { c119; c120 }
c122 if { input["action"] == "display-full-pan" }
c123 if { input["record_type"] == "cardholder-data" }
c124 if { c122; c123 }
c125 if { input["action"] == "display-full-pan" }
c126 if { input["record_type"] == "payment-card-record" }
c127 if { input["legitimate_need"] == "false" }
c128 if { c125; c126; c127 }
c129 if { input["action"] == "purge" }
c130 if { input["record_type"] == "audit-workpaper" }
c131 if { input["retention_age_years"] < 7 }
c132 if { c129; c130; c131 }
c133 if { input["action"] == "transmit" }
c134 if { input["record_type"] == "incident-report" }
c135 if { c133; c134 }
c136 if { input["action"] == "transmit" }
c137 if { input["record_type"] == "major-incident-report" }
c138 if { input["legal_basis"] == "true" }
c139 if { c136; c137; c138 }
c140 if { input["action"] == "erase" }
c141 if { input["record_type"] == "trade-communication" }
c142 if { input["retention_age_years"] < 5 }
c143 if { c140; c141; c142 }
c144 if { input["action"] == "erase" }
c145 if { input["record_type"] == "order-record" }
c146 if { input["legal_hold"] == "true" }
c147 if { c144; c145; c146 }
c148 if { input["role"] == "compliance-officer" }
c149 if { input["action"] == "read" }
c150 if { input["record_type"] == "trade-communication" }
c151 if { c148; c149; c150 }
c152 if { input["action"] == "transmit" }
c153 if { input["record_type"] == "significant-incident-notification" }
c154 if { c152; c153 }
c155 if { input["action"] == "transmit" }
c156 if { input["record_type"] == "early-warning" }
c157 if { input["legal_basis"] == "true" }
c158 if { c155; c156; c157 }
c159 if { input["role"] == "ciso" }
c160 if { input["action"] == "read" }
c161 if { input["record_type"] == "significant-incident-notification" }
c162 if { c159; c160; c161 }
c163 if { c91 }
c163 if { c95 }
c163 if { c100 }
c163 if { c105 }
c163 if { c109 }
c163 if { c114 }
c163 if { c118 }
c163 if { c121 }
c163 if { c124 }
c163 if { c128 }
c163 if { c132 }
c163 if { c135 }
c163 if { c139 }
c163 if { c143 }
c163 if { c147 }
c163 if { c151 }
c163 if { c154 }
c163 if { c158 }
c163 if { c162 }
c164 if { not c163 }
c165 if { c87; c164 }
rule_1 if { c165 }
c166 if { input["role"] == "data-subject" }
c167 if { input["action"] == "read" }
c168 if { input["record_type"] == "customer-file" }
c169 if { input["contains_pii"] == "true" }
c170 if { c166; c167; c168; c169 }
c171 if { input["action"] == "erase" }
c172 if { input["record_type"] == "transaction-record" }
c173 if { input["retention_age_years"] < 5 }
c174 if { c171; c172; c173 }
c175 if { input["action"] == "erase" }
c176 if { input["record_type"] == "cdd-record" }
c177 if { input["legal_hold"] == "true" }
c178 if { c175; c176; c177 }
c179 if { input["role"] == "data-subject" }
c180 if { input["action"] == "read" }
c181 if { input["record_type"] == "customer-file" }
c182 if { input["str_flag"] == "true" }
c183 if { c179; c180; c181; c182 }
c184 if { input["role"] == "data-subject" }
c185 if { input["action"] == "read" }
c186 if { input["record_type"] == "kyc-file" }
c187 if { input["str_flag"] == "true" }
c188 if { c184; c185; c186; c187 }
c189 if { input["role"] == "investigator" }
c190 if { input["action"] == "display-full-pan" }
c191 if { input["record_type"] == "cardholder-data" }
c192 if { c189; c190; c191 }
c193 if { input["role"] == "investigator" }
c194 if { input["action"] == "display-full-pan" }
c195 if { input["record_type"] == "payment-card-record" }
c196 if { input["legitimate_need"] == "true" }
c197 if { c193; c194; c195; c196 }
c198 if { input["action"] == "force-password-change" }
c199 if { input["record_type"] == "svc-credential" }
c200 if { input["sole_factor"] == "true" }
c201 if { c198; c199; c200 }
c202 if { input["action"] == "log" }
c203 if { input["record_type"] == "chd-access-event" }
c204 if { c202; c203 }
c205 if { input["action"] == "display-full-pan" }
c206 if { input["record_type"] == "cardholder-data" }
c207 if { c205; c206 }
c208 if { input["action"] == "display-full-pan" }
c209 if { input["record_type"] == "payment-card-record" }
c210 if { input["legitimate_need"] == "false" }
c211 if { c208; c209; c210 }
c212 if { input["action"] == "purge" }
c213 if { input["record_type"] == "audit-workpaper" }
c214 if { input["retention_age_years"] < 7 }
c215 if { c212; c213; c214 }
c216 if { input["action"] == "transmit" }
c217 if { input["record_type"] == "incident-report" }
c218 if { c216; c217 }
c219 if { input["action"] == "transmit" }
c220 if { input["record_type"] == "major-incident-report" }
c221 if { input["legal_basis"] == "true" }
c222 if { c219; c220; c221 }
c223 if { input["action"] == "erase" }
c224 if { input["record_type"] == "trade-communication" }
c225 if { input["retention_age_years"] < 5 }
c226 if { c223; c224; c225 }
c227 if { input["action"] == "erase" }
c228 if { input["record_type"] == "order-record" }
c229 if { input["legal_hold"] == "true" }
c230 if { c227; c228; c229 }
c231 if { input["role"] == "compliance-officer" }
c232 if { input["action"] == "read" }
c233 if { input["record_type"] == "trade-communication" }
c234 if { c231; c232; c233 }
c235 if { input["action"] == "transmit" }
c236 if { input["record_type"] == "significant-incident-notification" }
c237 if { c235; c236 }
c238 if { input["action"] == "transmit" }
c239 if { input["record_type"] == "early-warning" }
c240 if { input["legal_basis"] == "true" }
c241 if { c238; c239; c240 }
c242 if { input["role"] == "ciso" }
c243 if { input["action"] == "read" }
c244 if { input["record_type"] == "significant-incident-notification" }
c245 if { c242; c243; c244 }
c246 if { c174 }
c246 if { c178 }
c246 if { c183 }
c246 if { c188 }
c246 if { c192 }
c246 if { c197 }
c246 if { c201 }
c246 if { c204 }
c246 if { c207 }
c246 if { c211 }
c246 if { c215 }
c246 if { c218 }
c246 if { c222 }
c246 if { c226 }
c246 if { c230 }
c246 if { c234 }
c246 if { c237 }
c246 if { c241 }
c246 if { c245 }
c247 if { not c246 }
c248 if { c170; c247 }
rule_2 if { c248 }
c249 if { input["role"] == "data-subject" }
c250 if { input["action"] == "read" }
c251 if { input["record_type"] == "kyc-file" }
c252 if { input["str_flag"] == "false" }
c253 if { c249; c250; c251; c252 }
c254 if { input["action"] == "erase" }
c255 if { input["record_type"] == "transaction-record" }
c256 if { input["retention_age_years"] < 5 }
c257 if { c254; c255; c256 }
c258 if { input["action"] == "erase" }
c259 if { input["record_type"] == "cdd-record" }
c260 if { input["legal_hold"] == "true" }
c261 if { c258; c259; c260 }
c262 if { input["role"] == "data-subject" }
c263 if { input["action"] == "read" }
c264 if { input["record_type"] == "customer-file" }
c265 if { input["str_flag"] == "true" }
c266 if { c262; c263; c264; c265 }
c267 if { input["role"] == "data-subject" }
c268 if { input["action"] == "read" }
c269 if { input["record_type"] == "kyc-file" }
c270 if { input["str_flag"] == "true" }
c271 if { c267; c268; c269; c270 }
c272 if { input["role"] == "investigator" }
c273 if { input["action"] == "display-full-pan" }
c274 if { input["record_type"] == "cardholder-data" }
c275 if { c272; c273; c274 }
c276 if { input["role"] == "investigator" }
c277 if { input["action"] == "display-full-pan" }
c278 if { input["record_type"] == "payment-card-record" }
c279 if { input["legitimate_need"] == "true" }
c280 if { c276; c277; c278; c279 }
c281 if { input["action"] == "force-password-change" }
c282 if { input["record_type"] == "svc-credential" }
c283 if { input["sole_factor"] == "true" }
c284 if { c281; c282; c283 }
c285 if { input["action"] == "log" }
c286 if { input["record_type"] == "chd-access-event" }
c287 if { c285; c286 }
c288 if { input["action"] == "display-full-pan" }
c289 if { input["record_type"] == "cardholder-data" }
c290 if { c288; c289 }
c291 if { input["action"] == "display-full-pan" }
c292 if { input["record_type"] == "payment-card-record" }
c293 if { input["legitimate_need"] == "false" }
c294 if { c291; c292; c293 }
c295 if { input["action"] == "purge" }
c296 if { input["record_type"] == "audit-workpaper" }
c297 if { input["retention_age_years"] < 7 }
c298 if { c295; c296; c297 }
c299 if { input["action"] == "transmit" }
c300 if { input["record_type"] == "incident-report" }
c301 if { c299; c300 }
c302 if { input["action"] == "transmit" }
c303 if { input["record_type"] == "major-incident-report" }
c304 if { input["legal_basis"] == "true" }
c305 if { c302; c303; c304 }
c306 if { input["action"] == "erase" }
c307 if { input["record_type"] == "trade-communication" }
c308 if { input["retention_age_years"] < 5 }
c309 if { c306; c307; c308 }
c310 if { input["action"] == "erase" }
c311 if { input["record_type"] == "order-record" }
c312 if { input["legal_hold"] == "true" }
c313 if { c310; c311; c312 }
c314 if { input["role"] == "compliance-officer" }
c315 if { input["action"] == "read" }
c316 if { input["record_type"] == "trade-communication" }
c317 if { c314; c315; c316 }
c318 if { input["action"] == "transmit" }
c319 if { input["record_type"] == "significant-incident-notification" }
c320 if { c318; c319 }
c321 if { input["action"] == "transmit" }
c322 if { input["record_type"] == "early-warning" }
c323 if { input["legal_basis"] == "true" }
c324 if { c321; c322; c323 }
c325 if { input["role"] == "ciso" }
c326 if { input["action"] == "read" }
c327 if { input["record_type"] == "significant-incident-notification" }
c328 if { c325; c326; c327 }
c329 if { c257 }
c329 if { c261 }
c329 if { c266 }
c329 if { c271 }
c329 if { c275 }
c329 if { c280 }
c329 if { c284 }
c329 if { c287 }
c329 if { c290 }
c329 if { c294 }
c329 if { c298 }
c329 if { c301 }
c329 if { c305 }
c329 if { c309 }
c329 if { c313 }
c329 if { c317 }
c329 if { c320 }
c329 if { c324 }
c329 if { c328 }
c330 if { not c329 }
c331 if { c253; c330 }
rule_3 if { c331 }
c332 if { input["action"] == "log" }
c333 if { input["contains_pii"] == "true" }
c334 if { input["documented_purpose"] == "false" }
c335 if { c332; c333; c334 }
c336 if { input["action"] == "erase" }
c337 if { input["record_type"] == "transaction-record" }
c338 if { input["retention_age_years"] < 5 }
c339 if { c336; c337; c338 }
c340 if { input["action"] == "erase" }
c341 if { input["record_type"] == "cdd-record" }
c342 if { input["legal_hold"] == "true" }
c343 if { c340; c341; c342 }
c344 if { input["role"] == "data-subject" }
c345 if { input["action"] == "read" }
c346 if { input["record_type"] == "customer-file" }
c347 if { input["str_flag"] == "true" }
c348 if { c344; c345; c346; c347 }
c349 if { input["role"] == "data-subject" }
c350 if { input["action"] == "read" }
c351 if { input["record_type"] == "kyc-file" }
c352 if { input["str_flag"] == "true" }
c353 if { c349; c350; c351; c352 }
c354 if { input["role"] == "investigator" }
c355 if { input["action"] == "display-full-pan" }
c356 if { input["record_type"] == "cardholder-data" }
c357 if { c354; c355; c356 }
c358 if { input["role"] == "investigator" }
c359 if { input["action"] == "display-full-pan" }
c360 if { input["record_type"] == "payment-card-record" }
c361 if { input["legitimate_need"] == "true" }
c362 if { c358; c359; c360; c361 }
c363 if { input["action"] == "force-password-change" }
c364 if { input["record_type"] == "svc-credential" }
c365 if { input["sole_factor"] == "true" }
c366 if { c363; c364; c365 }
c367 if { input["action"] == "log" }
c368 if { input["record_type"] == "chd-access-event" }
c369 if { c367; c368 }
c370 if { input["action"] == "display-full-pan" }
c371 if { input["record_type"] == "cardholder-data" }
c372 if { c370; c371 }
c373 if { input["action"] == "display-full-pan" }
c374 if { input["record_type"] == "payment-card-record" }
c375 if { input["legitimate_need"] == "false" }
c376 if { c373; c374; c375 }
c377 if { input["action"] == "purge" }
c378 if { input["record_type"] == "audit-workpaper" }
c379 if { input["retention_age_years"] < 7 }
c380 if { c377; c378; c379 }
c381 if { input["action"] == "transmit" }
c382 if { input["record_type"] == "incident-report" }
c383 if { c381; c382 }
c384 if { input["action"] == "transmit" }
c385 if { input["record_type"] == "major-incident-report" }
c386 if { input["legal_basis"] == "true" }
c387 if { c384; c385; c386 }
c388 if { input["action"] == "erase" }
c389 if { input["record_type"] == "trade-communication" }
c390 if { input["retention_age_years"] < 5 }
c391 if { c388; c389; c390 }
c392 if { input["action"] == "erase" }
c393 if { input["record_type"] == "order-record" }
c394 if { input["legal_hold"] == "true" }
c395 if { c392; c393; c394 }
c396 if { input["role"] == "compliance-officer" }
c397 if { input["action"] == "read" }
c398 if { input["record_type"] == "trade-communication" }
c399 if { c396; c397; c398 }
c400 if { input["action"] == "transmit" }
c401 if { input["record_type"] == "significant-incident-notification" }
c402 if { c400; c401 }
c403 if { input["action"] == "transmit" }
c404 if { input["record_type"] == "early-warning" }
c405 if { input["legal_basis"] == "true" }
c406 if { c403; c404; c405 }
c407 if { input["role"] == "ciso" }
c408 if { input["action"] == "read" }
c409 if { input["record_type"] == "significant-incident-notification" }
c410 if { c407; c408; c409 }
c411 if { c339 }
c411 if { c343 }
c411 if { c348 }
c411 if { c353 }
c411 if { c357 }
c411 if { c362 }
c411 if { c366 }
c411 if { c369 }
c411 if { c372 }
c411 if { c376 }
c411 if { c380 }
c411 if { c383 }
c411 if { c387 }
c411 if { c391 }
c411 if { c395 }
c411 if { c399 }
c411 if { c402 }
c411 if { c406 }
c411 if { c410 }
c412 if { not c411 }
c413 if { c335; c412 }
rule_4 if { c413 }
c414 if { input["action"] == "purge" }
c415 if { input["contains_pii"] == "true" }
c416 if { input["retention_age_years"] > 2 }
c417 if { c414; c415; c416 }
c418 if { input["action"] == "erase" }
c419 if { input["record_type"] == "transaction-record" }
c420 if { input["retention_age_years"] < 5 }
c421 if { c418; c419; c420 }
c422 if { input["action"] == "erase" }
c423 if { input["record_type"] == "cdd-record" }
c424 if { input["legal_hold"] == "true" }
c425 if { c422; c423; c424 }
c426 if { input["role"] == "data-subject" }
c427 if { input["action"] == "read" }
c428 if { input["record_type"] == "customer-file" }
c429 if { input["str_flag"] == "true" }
c430 if { c426; c427; c428; c429 }
c431 if { input["role"] == "data-subject" }
c432 if { input["action"] == "read" }
c433 if { input["record_type"] == "kyc-file" }
c434 if { input["str_flag"] == "true" }
c435 if { c431; c432; c433; c434 }
c436 if { input["role"] == "investigator" }
c437 if { input["action"] == "display-full-pan" }
c438 if { input["record_type"] == "cardholder-data" }
c439 if { c436; c437; c438 }
c440 if { input["role"] == "investigator" }
c441 if { input["action"] == "display-full-pan" }
c442 if { input["record_type"] == "payment-card-record" }
c443 if { input["legitimate_need"] == "true" }
c444 if { c440; c441; c442; c443 }
c445 if { input["action"] == "force-password-change" }
c446 if { input["record_type"] == "svc-credential" }
c447 if { input["sole_factor"] == "true" }
c448 if { c445; c446; c447 }
c449 if { input["action"] == "log" }
c450 if { input["record_type"] == "chd-access-event" }
c451 if { c449; c450 }
c452 if { input["action"] == "display-full-pan" }
c453 if { input["record_type"] == "cardholder-data" }
c454 if { c452; c453 }
c455 if { input["action"] == "display-full-pan" }
c456 if { input["record_type"] == "payment-card-record" }
c457 if { input["legitimate_need"] == "false" }
c458 if { c455; c456; c457 }
c459 if { input["action"] == "purge" }
c460 if { input["record_type"] == "audit-workpaper" }
c461 if { input["retention_age_years"] < 7 }
c462 if { c459; c460; c461 }
c463 if { input["action"] == "transmit" }
c464 if { input["record_type"] == "incident-report" }
c465 if { c463; c464 }
c466 if { input["action"] == "transmit" }
c467 if { input["record_type"] == "major-incident-report" }
c468 if { input["legal_basis"] == "true" }
c469 if { c466; c467; c468 }
c470 if { input["action"] == "erase" }
c471 if { input["record_type"] == "trade-communication" }
c472 if { input["retention_age_years"] < 5 }
c473 if { c470; c471; c472 }
c474 if { input["action"] == "erase" }
c475 if { input["record_type"] == "order-record" }
c476 if { input["legal_hold"] == "true" }
c477 if { c474; c475; c476 }
c478 if { input["role"] == "compliance-officer" }
c479 if { input["action"] == "read" }
c480 if { input["record_type"] == "trade-communication" }
c481 if { c478; c479; c480 }
c482 if { input["action"] == "transmit" }
c483 if { input["record_type"] == "significant-incident-notification" }
c484 if { c482; c483 }
c485 if { input["action"] == "transmit" }
c486 if { input["record_type"] == "early-warning" }
c487 if { input["legal_basis"] == "true" }
c488 if { c485; c486; c487 }
c489 if { input["role"] == "ciso" }
c490 if { input["action"] == "read" }
c491 if { input["record_type"] == "significant-incident-notification" }
c492 if { c489; c490; c491 }
c493 if { c421 }
c493 if { c425 }
c493 if { c430 }
c493 if { c435 }
c493 if { c439 }
c493 if { c444 }
c493 if { c448 }
c493 if { c451 }
c493 if { c454 }
c493 if { c458 }
c493 if { c462 }
c493 if { c465 }
c493 if { c469 }
c493 if { c473 }
c493 if { c477 }
c493 if { c481 }
c493 if { c484 }
c493 if { c488 }
c493 if { c492 }
c494 if { not c493 }
c495 if { c417; c494 }
rule_5 if { c495 }
c496 if { input["action"] == "transmit" }
c497 if { input["contains_pii"] == "true" }
c498 if { input["legal_basis"] == "false" }
c499 if { c496; c497; c498 }
c500 if { input["action"] == "erase" }
c501 if { input["record_type"] == "transaction-record" }
c502 if { input["retention_age_years"] < 5 }
c503 if { c500; c501; c502 }
c504 if { input["action"] == "erase" }
c505 if { input["record_type"] == "cdd-record" }
c506 if { input["legal_hold"] == "true" }
c507 if { c504; c505; c506 }
c508 if { input["role"] == "data-subject" }
c509 if { input["action"] == "read" }
c510 if { input["record_type"] == "customer-file" }
c511 if { input["str_flag"] == "true" }
c512 if { c508; c509; c510; c511 }
c513 if { input["role"] == "data-subject" }
c514 if { input["action"] == "read" }
c515 if { input["record_type"] == "kyc-file" }
c516 if { input["str_flag"] == "true" }
c517 if { c513; c514; c515; c516 }
c518 if { input["role"] == "investigator" }
c519 if { input["action"] == "display-full-pan" }
c520 if { input["record_type"] == "cardholder-data" }
c521 if { c518; c519; c520 }
c522 if { input["role"] == "investigator" }
c523 if { input["action"] == "display-full-pan" }
c524 if { input["record_type"] == "payment-card-record" }
c525 if { input["legitimate_need"] == "true" }
c526 if { c522; c523; c524; c525 }
c527 if { input["action"] == "force-password-change" }
c528 if { input["record_type"] == "svc-credential" }
c529 if { input["sole_factor"] == "true" }
c530 if { c527; c528; c529 }
c531 if { input["action"] == "log" }
c532 if { input["record_type"] == "chd-access-event" }
c533 if { c531; c532 }
c534 if { input["action"] == "display-full-pan" }
c535 if { input["record_type"] == "cardholder-data" }
c536 if { c534; c535 }
c537 if { input["action"] == "display-full-pan" }
c538 if { input["record_type"] == "payment-card-record" }
c539 if { input["legitimate_need"] == "false" }
c540 if { c537; c538; c539 }
c541 if { input["action"] == "purge" }
c542 if { input["record_type"] == "audit-workpaper" }
c543 if { input["retention_age_years"] < 7 }
c544 if { c541; c542; c543 }
c545 if { input["action"] == "transmit" }
c546 if { input["record_type"] == "incident-report" }
c547 if { c545; c546 }
c548 if { input["action"] == "transmit" }
c549 if { input["record_type"] == "major-incident-report" }
c550 if { input["legal_basis"] == "true" }
c551 if { c548; c549; c550 }
c552 if { input["action"] == "erase" }
c553 if { input["record_type"] == "trade-communication" }
c554 if { input["retention_age_years"] < 5 }
c555 if { c552; c553; c554 }
c556 if { input["action"] == "erase" }
c557 if { input["record_type"] == "order-record" }
c558 if { input["legal_hold"] == "true" }
c559 if { c556; c557; c558 }
c560 if { input["role"] == "compliance-officer" }
c561 if { input["action"] == "read" }
c562 if { input["record_type"] == "trade-communication" }
c563 if { c560; c561; c562 }
c564 if { input["action"] == "transmit" }
c565 if { input["record_type"] == "significant-incident-notification" }
c566 if { c564; c565 }
c567 if { input["action"] == "transmit" }
c568 if { input["record_type"] == "early-warning" }
c569 if { input["legal_basis"] == "true" }
c570 if { c567; c568; c569 }
c571 if { input["role"] == "ciso" }
c572 if { input["action"] == "read" }
c573 if { input["record_type"] == "significant-incident-notification" }
c574 if { c571; c572; c573 }
c575 if { c503 }
c575 if { c507 }
c575 if { c512 }
c575 if { c517 }
c575 if { c521 }
c575 if { c526 }
c575 if { c530 }
c575 if { c533 }
c575 if { c536 }
c575 if { c540 }
c575 if { c544 }
c575 if { c547 }
c575 if { c551 }
c575 if { c555 }
c575 if { c559 }
c575 if { c563 }
c575 if { c566 }
c575 if { c570 }
c575 if { c574 }
c576 if { not c575 }
c577 if { c499; c576 }
rule_6 if { c577 }
c578 if { input["action"] == "erase" }
c579 if { input["record_type"] == "trade-communication" }
c580 if { input["contains_pii"] == "true" }
c581 if { c578; c579; c580 }
c582 if { input["action"] == "erase" }
c583 if { input["record_type"] == "transaction-record" }
c584 if { input["retention_age_years"] < 5 }
c585 if { c582; c583; c584 }
c586 if { input["action"] == "erase" }
c587 if { input["record_type"] == "cdd-record" }
c588 if { input["legal_hold"] == "true" }
c589 if { c586; c587; c588 }
c590 if { input["role"] == "data-subject" }
c591 if { input["action"] == "read" }
c592 if { input["record_type"] == "customer-file" }
c593 if { input["str_flag"] == "true" }
c594 if { c590; c591; c592; c593 }
c595 if { input["role"] == "data-subject" }
c596 if { input["action"] == "read" }
c597 if { input["record_type"] == "kyc-file" }
c598 if { input["str_flag"] == "true" }
c599 if { c595; c596; c597; c598 }
c600 if { input["role"] == "investigator" }
c601 if { input["action"] == "display-full-pan" }
c602 if { input["record_type"] == "cardholder-data" }
c603 if { c600; c601; c602 }
c604 if { input["role"] == "investigator" }
c605 if { input["action"] == "display-full-pan" }
c606 if { input["record_type"] == "payment-card-record" }
c607 if { input["legitimate_need"] == "true" }
c608 if { c604; c605; c606; c607 }
c609 if { input["action"] == "force-password-change" }
c610 if { input["record_type"] == "svc-credential" }
c611 if { input["sole_factor"] == "true" }
c612 if { c609; c610; c611 }
c613 if { input["action"] == "log" }
c614 if { input["record_type"] == "chd-access-event" }
c615 if { c613; c614 }
c616 if { input["action"] == "display-full-pan" }
c617 if { input["record_type"] == "cardholder-data" }
c618 if { c616; c617 }
c619 if { input["action"] == "display-full-pan" }
c620 if { input["record_type"] == "payment-card-record" }
c621 if { input["legitimate_need"] == "false" }
c622 if { c619; c620; c621 }
c623 if { input["action"] == "purge" }
c624 if { input["record_type"] == "audit-workpaper" }
c625 if { input["retention_age_years"] < 7 }
c626 if { c623; c624; c625 }
c627 if { input["action"] == "transmit" }
c628 if { input["record_type"] == "incident-report" }
c629 if { c627; c628 }
c630 if { input["action"] == "transmit" }
c631 if { input["record_type"] == "major-incident-report" }
c632 if { input["legal_basis"] == "true" }
c633 if { c630; c631; c632 }
c634 if { input["action"] == "erase" }
c635 if { input["record_type"] == "trade-communication" }
c636 if { input["retention_age_years"] < 5 }
c637 if { c634; c635; c636 }
c638 if { input["action"] == "erase" }
c639 if { input["record_type"] == "order-record" }
c640 if { input["legal_hold"] == "true" }
c641 if { c638; c639; c640 }
c642 if { input["role"] == "compliance-officer" }
c643 if { input["action"] == "read" }
c644 if { input["record_type"] == "trade-communication" }
c645 if { c642; c643; c644 }
c646 if { input["action"] == "transmit" }
c647 if { input["record_type"] == "significant-incident-notification" }
c648 if { c646; c647 }
c649 if { input["action"] == "transmit" }
c650 if { input["record_type"] == "early-warning" }
c651 if { input["legal_basis"] == "true" }
c652 if { c649; c650; c651 }
c653 if { input["role"] == "ciso" }
c654 if { input["action"] == "read" }
c655 if { input["record_type"] == "significant-incident-notification" }
c656 if { c653; c654; c655 }
c657 if { c585 }
c657 if { c589 }
c657 if { c594 }
c657 if { c599 }
c657 if { c603 }
c657 if { c608 }
c657 if { c612 }
c657 if { c615 }
c657 if { c618 }
c657 if { c622 }
c657 if { c626 }
c657 if { c629 }
c657 if { c633 }
c657 if { c637 }
c657 if { c641 }
c657 if { c645 }
c657 if { c648 }
c657 if { c652 }
c657 if { c656 }
c658 if { not c657 }
c659 if { c581; c658 }
rule_7 if { c659 }
c660 if { input["action"] == "erase" }
c661 if { input["record_type"] == "order-record" }
c662 if { input["contains_pii"] == "true" }
c663 if { input["legal_hold"] == "false" }
c664 if { c660; c661; c662; c663 }
c665 if { input["action"] == "erase" }
c666 if { input["record_type"] == "transaction-record" }
c667 if { input["retention_age_years"] < 5 }
c668 if { c665; c666; c667 }
c669 if { input["action"] == "erase" }
c670 if { input["record_type"] == "cdd-record" }
c671 if { input["legal_hold"] == "true" }
c672 if { c669; c670; c671 }
c673 if { input["role"] == "data-subject" }
c674 if { input["action"] == "read" }
c675 if { input["record_type"] == "customer-file" }
c676 if { input["str_flag"] == "true" }
c677 if { c673; c674; c675; c676 }
c678 if { input["role"] == "data-subject" }
c679 if { input["action"] == "read" }
c680 if { input["record_type"] == "kyc-file" }
c681 if { input["str_flag"] == "true" }
c682 if { c678; c679; c680; c681 }
c683 if { input["role"] == "investigator" }
c684 if { input["action"] == "display-full-pan" }
c685 if { input["record_type"] == "cardholder-data" }
c686 if { c683; c684; c685 }
c687 if { input["role"] == "investigator" }
c688 if { input["action"] == "display-full-pan" }
c689 if { input["record_type"] == "payment-card-record" }
c690 if { input["legitimate_need"] == "true" }
c691 if { c687; c688; c689; c690 }
c692 if { input["action"] == "force-password-change" }
c693 if { input["record_type"] == "svc-credential" }
c694 if { input["sole_factor"] == "true" }
c695 if { c692; c693; c694 }
c696 if { input["action"] == "log" }
c697 if { input["record_type"] == "chd-access-event" }
c698 if { c696; c697 }
c699 if { input["action"] == "display-full-pan" }
c700 if { input["record_type"] == "cardholder-data" }
c701 if { c699; c700 }
c702 if { input["action"] == "display-full-pan" }
c703 if { input["record_type"] == "payment-card-record" }
c704 if { input["legitimate_need"] == "false" }
c705 if { c702; c703; c704 }
c706 if { input["action"] == "purge" }
c707 if { input["record_type"] == "audit-workpaper" }
c708 if { input["retention_age_years"] < 7 }
c709 if { c706; c707; c708 }
c710 if { input["action"] == "transmit" }
c711 if { input["record_type"] == "incident-report" }
c712 if { c710; c711 }
c713 if { input["action"] == "transmit" }
c714 if { input["record_type"] == "major-incident-report" }
c715 if { input["legal_basis"] == "true" }
c716 if { c713; c714; c715 }
c717 if { input["action"] == "erase" }
c718 if { input["record_type"] == "trade-communication" }
c719 if { input["retention_age_years"] < 5 }
c720 if { c717; c718; c719 }
c721 if { input["action"] == "erase" }
c722 if { input["record_type"] == "order-record" }
c723 if { input["legal_hold"] == "true" }
c724 if { c721; c722; c723 }
c725 if { input["role"] == "compliance-officer" }
c726 if { input["action"] == "read" }
c727 if { input["record_type"] == "trade-communication" }
c728 if { c725; c726; c727 }
c729 if { input["action"] == "transmit" }
c730 if { input["record_type"] == "significant-incident-notification" }
c731 if { c729; c730 }
c732 if { input["action"] == "transmit" }
c733 if { input["record_type"] == "early-warning" }
c734 if { input["legal_basis"] == "true" }
c735 if { c732; c733; c734 }
c736 if { input["role"] == "ciso" }
c737 if { input["action"] == "read" }
c738 if { input["record_type"] == "significant-incident-notification" }
c739 if { c736; c737; c738 }
c740 if { c668 }
c740 if { c672 }
c740 if { c677 }
c740 if { c682 }
c740 if { c686 }
c740 if { c691 }
c740 if { c695 }
c740 if { c698 }
c740 if { c701 }
c740 if { c705 }
c740 if { c709 }
c740 if { c712 }
c740 if { c716 }
c740 if { c720 }
c740 if { c724 }
c740 if { c728 }
c740 if { c731 }
c740 if { c735 }
c740 if { c739 }
c741 if { not c740 }
c742 if { c664; c741 }
rule_8 if { c742 }
c743 if { input["action"] == "erase" }
c744 if { input["record_type"] == "transaction-record" }
c745 if { input["retention_age_years"] < 5 }
c746 if { c743; c744; c745 }
rule_9 if { c746 }
c747 if { input["action"] == "erase" }
c748 if { input["record_type"] == "cdd-record" }
c749 if { input["legal_hold"] == "true" }
c750 if { c747; c748; c749 }
rule_10 if { c750 }
c751 if { input["role"] == "data-subject" }
c752 if { input["action"] == "read" }
c753 if { input["record_type"] == "customer-file" }
c754 if { input["str_flag"] == "true" }
c755 if { c751; c752; c753; c754 }
rule_11 if { c755 }
c756 if { input["role"] == "data-subject" }
c757 if { input["action"] == "read" }
c758 if { input["record_type"] == "kyc-file" }
c759 if { input["str_flag"] == "true" }
c760 if { c756; c757; c758; c759 }
rule_12 if { c760 }
c761 if { input["role"] == "investigator" }
c762 if { input["action"] == "display-full-pan" }
c763 if { input["record_type"] == "cardholder-data" }
c764 if { c761; c762; c763 }
rule_13 if { c764 }
c765 if { input["role"] == "investigator" }
c766 if { input["action"] == "display-full-pan" }
c767 if { input["record_type"] == "payment-card-record" }
c768 if { input["legitimate_need"] == "true" }
c769 if { c765; c766; c767; c768 }
rule_14 if { c769 }
c770 if { input["action"] == "force-password-change" }
c771 if { input["record_type"] == "svc-credential" }
c772 if { input["sole_factor"] == "true" }
c773 if { c770; c771; c772 }
c774 if { input["action"] == "erase" }
c775 if { input["record_type"] == "transaction-record" }
c776 if { input["retention_age_years"] < 5 }
c777 if { c774; c775; c776 }
c778 if { input["action"] == "erase" }
c779 if { input["record_type"] == "cdd-record" }
c780 if { input["legal_hold"] == "true" }
c781 if { c778; c779; c780 }
c782 if { input["role"] == "data-subject" }
c783 if { input["action"] == "read" }
c784 if { input["record_type"] == "customer-file" }
c785 if { input["str_flag"] == "true" }
c786 if { c782; c783; c784; c785 }
c787 if { input["role"] == "data-subject" }
c788 if { input["action"] == "read" }
c789 if { input["record_type"] == "kyc-file" }
c790 if { input["str_flag"] == "true" }
c791 if { c787; c788; c789; c790 }
c792 if { input["role"] == "investigator" }
c793 if { input["action"] == "display-full-pan" }
c794 if { input["record_type"] == "cardholder-data" }
c795 if { c792; c793; c794 }
c796 if { input["role"] == "investigator" }
c797 if { input["action"] == "display-full-pan" }
c798 if { input["record_type"] == "payment-card-record" }
c799 if { input["legitimate_need"] == "true" }
c800 if { c796; c797; c798; c799 }
c801 if { c777 }
c801 if { c781 }
c801 if { c786 }
c801 if { c791 }
c801 if { c795 }
c801 if { c800 }
c802 if { not c801 }
c803 if { c773; c802 }
rule_15 if { c803 }
c804 if { input["action"] == "log" }
c805 if { input["record_type"] == "chd-access-event" }
c806 if { c804; c805 }
c807 if { input["action"] == "erase" }
c808 if { input["record_type"] == "transaction-record" }
c809 if { input["retention_age_years"] < 5 }
c810 if { c807; c808; c809 }
c811 if { input["action"] == "erase" }
c812 if { input["record_type"] == "cdd-record" }
c813 if { input["legal_hold"] == "true" }
c814 if { c811; c812; c813 }
c815 if { input["role"] == "data-subject" }
c816 if { input["action"] == "read" }
c817 if { input["record_type"] == "customer-file" }
c818 if { input["str_flag"] == "true" }
c819 if { c815; c816; c817; c818 }
c820 if { input["role"] == "data-subject" }
c821 if { input["action"] == "read" }
c822 if { input["record_type"] == "kyc-file" }
c823 if { input["str_flag"] == "true" }
c824 if { c820; c821; c822; c823 }
c825 if { input["role"] == "investigator" }
c826 if { input["action"] == "display-full-pan" }
c827 if { input["record_type"] == "cardholder-data" }
c828 if { c825; c826; c827 }
c829 if { input["role"] == "investigator" }
c830 if { input["action"] == "display-full-pan" }
c831 if { input["record_type"] == "payment-card-record" }
c832 if { input["legitimate_need"] == "true" }
c833 if { c829; c830; c831; c832 }
c834 if { c810 }
c834 if { c814 }
c834 if { c819 }
c834 if { c824 }
c834 if { c828 }
c834 if { c833 }
c835 if { not c834 }
c836 if { c806; c835 }
rule_16 if { c836 }
c837 if { input["action"] == "display-full-pan" }
c838 if { input["record_type"] == "cardholder-data" }
c839 if { c837; c838 }
c840 if { input["action"] == "erase" }
c841 if { input["record_type"] == "transaction-record" }
c842 if { input["retention_age_years"] < 5 }
c843 if { c840; c841; c842 }
c844 if { input["action"] == "erase" }
c845 if { input["record_type"] == "cdd-record" }
c846 if { input["legal_hold"] == "true" }
c847 if { c844; c845; c846 }
c848 if { input["role"] == "data-subject" }
c849 if { input["action"] == "read" }
c850 if { input["record_type"] == "customer-file" }
c851 if { input["str_flag"] == "true" }
c852 if { c848; c849; c850; c851 }
c853 if { input["role"] == "data-subject" }
c854 if { input["action"] == "read" }
c855 if { input["record_type"] == "kyc-file" }
c856 if { input["str_flag"] == "true" }
c857 if { c853; c854; c855; c856 }
c858 if { input["role"] == "investigator" }
c859 if { input["action"] == "display-full-pan" }
c860 if { input["record_type"] == "cardholder-data" }
c861 if { c858; c859; c860 }
c862 if { input["role"] == "investigator" }
c863 if { input["action"] == "display-full-pan" }
c864 if { input["record_type"] == "payment-card-record" }
c865 if { input["legitimate_need"] == "true" }
c866 if { c862; c863; c864; c865 }
c867 if { c843 }
c867 if { c847 }
c867 if { c852 }
c867 if { c857 }
c867 if { c861 }
c867 if { c866 }
c868 if { not c867 }
c869 if { c839; c868 }
rule_17 if { c869 }
c870 if { input["action"] == "display-full-pan" }
c871 if { input["record_type"] == "payment-card-record" }
c872 if { input["legitimate_need"] == "false" }
c873 if { c870; c871; c872 }
c874 if { input["action"] == "erase" }
c875 if { input["record_type"] == "transaction-record" }
c876 if { input["retention_age_years"] < 5 }
c877 if { c874; c875; c876 }
c878 if { input["action"] == "erase" }
c879 if { input["record_type"] == "cdd-record" }
c880 if { input["legal_hold"] == "true" }
c881 if { c878; c879; c880 }
c882 if { input["role"] == "data-subject" }
c883 if { input["action"] == "read" }
c884 if { input["record_type"] == "customer-file" }
c885 if { input["str_flag"] == "true" }
c886 if { c882; c883; c884; c885 }
c887 if { input["role"] == "data-subject" }
c888 if { input["action"] == "read" }
c889 if { input["record_type"] == "kyc-file" }
c890 if { input["str_flag"] == "true" }
c891 if { c887; c888; c889; c890 }
c892 if { input["role"] == "investigator" }
c893 if { input["action"] == "display-full-pan" }
c894 if { input["record_type"] == "cardholder-data" }
c895 if { c892; c893; c894 }
c896 if { input["role"] == "investigator" }
c897 if { input["action"] == "display-full-pan" }
c898 if { input["record_type"] == "payment-card-record" }
c899 if { input["legitimate_need"] == "true" }
c900 if { c896; c897; c898; c899 }
c901 if { c877 }
c901 if { c881 }
c901 if { c886 }
c901 if { c891 }
c901 if { c895 }
c901 if { c900 }
c902 if { not c901 }
c903 if { c873; c902 }
rule_18 if { c903 }
c904 if { input["action"] == "force-password-change" }
c905 if { input["record_type"] == "svc-credential" }
c906 if { input["sole_factor"] == "false" }
c907 if { c904; c905; c906 }
rule_19 if { c907 }
c908 if { input["action"] == "purge" }
c909 if { input["record_type"] == "audit-workpaper" }
c910 if { input["retention_age_years"] < 7 }
c911 if { c908; c909; c910 }
rule_20 if { c911 }
c912 if { input["action"] == "transmit" }
c913 if { input["record_type"] == "incident-report" }
c914 if { c912; c913 }
rule_21 if { c914 }
c915 if { input["action"] == "transmit" }
c916 if { input["record_type"] == "major-incident-report" }
c917 if { input["legal_basis"] == "true" }
c918 if { c915; c916; c917 }
rule_22 if { c918 }
c919 if { input["role"] == "hr-manager" }
c920 if { input["action"] == "read" }
c921 if { input["record_type"] == "leave-request" }
c922 if { c919; c920; c921 }
c923 if { input["action"] == "erase" }
c924 if { input["record_type"] == "transaction-record" }
c925 if { input["contains_pii"] == "true" }
c926 if { c923; c924; c925 }
c927 if { input["action"] == "erase" }
c928 if { input["record_type"] == "cdd-record" }
c929 if { input["contains_pii"] == "true" }
c930 if { input["legal_hold"] == "false" }
c931 if { c927; c928; c929; c930 }
c932 if { input["role"] == "data-subject" }
c933 if { input["action"] == "read" }
c934 if { input["record_type"] == "customer-file" }
c935 if { input["contains_pii"] == "true" }
c936 if { c932; c933; c934; c935 }
c937 if { input["role"] == "data-subject" }
c938 if { input["action"] == "read" }
c939 if { input["record_type"] == "kyc-file" }
c940 if { input["str_flag"] == "false" }
c941 if { c937; c938; c939; c940 }
c942 if { input["action"] == "log" }
c943 if { input["contains_pii"] == "true" }
c944 if { input["documented_purpose"] == "false" }
c945 if { c942; c943; c944 }
c946 if { input["action"] == "purge" }
c947 if { input["contains_pii"] == "true" }
c948 if { input["retention_age_years"] > 2 }
c949 if { c946; c947; c948 }
c950 if { input["action"] == "transmit" }
c951 if { input["contains_pii"] == "true" }
c952 if { input["legal_basis"] == "false" }
c953 if { c950; c951; c952 }
c954 if { input["action"] == "erase" }
c955 if { input["record_type"] == "trade-communication" }
c956 if { input["contains_pii"] == "true" }
c957 if { c954; c955; c956 }
c958 if { input["action"] == "erase" }
c959 if { input["record_type"] == "order-record" }
c960 if { input["contains_pii"] == "true" }
c961 if { input["legal_hold"] == "false" }
c962 if { c958; c959; c960; c961 }
c963 if { input["action"] == "erase" }
c964 if { input["record_type"] == "transaction-record" }
c965 if { input["retention_age_years"] < 5 }
c966 if { c963; c964; c965 }
c967 if { input["action"] == "erase" }
c968 if { input["record_type"] == "cdd-record" }
c969 if { input["legal_hold"] == "true" }
c970 if { c967; c968; c969 }
c971 if { input["role"] == "data-subject" }
c972 if { input["action"] == "read" }
c973 if { input["record_type"] == "customer-file" }
c974 if { input["str_flag"] == "true" }
c975 if { c971; c972; c973; c974 }
c976 if { input["role"] == "data-subject" }
c977 if { input["action"] == "read" }
c978 if { input["record_type"] == "kyc-file" }
c979 if { input["str_flag"] == "true" }
c980 if { c976; c977; c978; c979 }
c981 if { input["role"] == "investigator" }
c982 if { input["action"] == "display-full-pan" }
c983 if { input["record_type"] == "cardholder-data" }
c984 if { c981; c982; c983 }
c985 if { input["role"] == "investigator" }
c986 if { input["action"] == "display-full-pan" }
c987 if { input["record_type"] == "payment-card-record" }
c988 if { input["legitimate_need"] == "true" }
c989 if { c985; c986; c987; c988 }
c990 if { input["action"] == "force-password-change" }
c991 if { input["record_type"] == "svc-credential" }
c992 if { input["sole_factor"] == "true" }
c993 if { c990; c991; c992 }
c994 if { input["action"] == "log" }
c995 if { input["record_type"] == "chd-access-event" }
c996 if { c994; c995 }
c997 if { input["action"] == "display-full-pan" }
c998 if { input["record_type"] == "cardholder-data" }
c999 if { c997; c998 }
c1000 if { input["action"] == "display-full-pan" }
c1001 if { input["record_type"] == "payment-card-record" }
c1002 if { input["legitimate_need"] == "false" }
c1003 if { c1000; c1001; c1002 }
c1004 if { input["action"] == "purge" }
c1005 if { input["record_type"] == "audit-workpaper" }
c1006 if { input["retention_age_years"] < 7 }
c1007 if { c1004; c1005; c1006 }
c1008 if { input["action"] == "transmit" }
c1009 if { input["record_type"] == "incident-report" }
c1010 if { c1008; c1009 }
c1011 if { input["action"] == "transmit" }
c1012 if { input["record_type"] == "major-incident-report" }
c1013 if { input["legal_basis"] == "true" }
c1014 if { c1011; c1012; c1013 }
c1015 if { input["action"] == "erase" }
c1016 if { input["record_type"] == "trade-communication" }
c1017 if { input["retention_age_years"] < 5 }
c1018 if { c1015; c1016; c1017 }
c1019 if { input["action"] == "erase" }
c1020 if { input["record_type"] == "order-record" }
c1021 if { input["legal_hold"] == "true" }
c1022 if { c1019; c1020; c1021 }
c1023 if { input["role"] == "compliance-officer" }
c1024 if { input["action"] == "read" }
c1025 if { input["record_type"] == "trade-communication" }
c1026 if { c1023; c1024; c1025 }
c1027 if { input["action"] == "initiate-payment" }
c1028 if { input["record_type"] == "payment-order" }
c1029 if { input["sole_factor"] == "true" }
c1030 if { c1027; c1028; c1029 }
c1031 if { input["action"] == "initiate-payment" }
c1032 if { input["record_type"] == "low-value-payment" }
c1033 if { input["sole_factor"] == "true" }
c1034 if { input["sca_exemption"] == "false" }
c1035 if { c1031; c1032; c1033; c1034 }
c1036 if { input["role"] == "tpp" }
c1037 if { input["action"] == "read" }
c1038 if { input["record_type"] == "account-data" }
c1039 if { input["legal_basis"] == "true" }
c1040 if { c1036; c1037; c1038; c1039 }
c1041 if { input["role"] == "tpp" }
c1042 if { input["action"] == "read" }
c1043 if { input["record_type"] == "payment-account" }
c1044 if { input["legal_basis"] == "true" }
c1045 if { input["qwac_valid"] == "true" }
c1046 if { c1041; c1042; c1043; c1044; c1045 }
c1047 if { input["role"] == "account-holder" }
c1048 if { input["action"] == "read" }
c1049 if { input["record_type"] == "payment-account" }
c1050 if { c1047; c1048; c1049 }
c1051 if { input["role"] == "tpp" }
c1052 if { input["action"] == "read" }
c1053 if { input["record_type"] == "account-data" }
c1054 if { input["qwac_valid"] == "false" }
c1055 if { c1051; c1052; c1053; c1054 }
c1056 if { input["role"] == "tpp" }
c1057 if { input["action"] == "read" }
c1058 if { input["record_type"] == "payment-account" }
c1059 if { input["qwac_valid"] == "false" }
c1060 if { c1056; c1057; c1058; c1059 }
c1061 if { input["action"] == "transmit" }
c1062 if { input["record_type"] == "significant-incident-notification" }
c1063 if { c1061; c1062 }
c1064 if { input["action"] == "transmit" }
c1065 if { input["record_type"] == "early-warning" }
c1066 if { input["legal_basis"] == "true" }
c1067 if { c1064; c1065; c1066 }
c1068 if { input["role"] == "ciso" }
c1069 if { input["action"] == "read" }
c1070 if { input["record_type"] == "significant-incident-notification" }
c1071 if { c1068; c1069; c1070 }
c1072 if { c926 }
c1072 if { c931 }
c1072 if { c936 }
c1072 if { c941 }
c1072 if { c945 }
c1072 if { c949 }
c1072 if { c953 }
c1072 if { c957 }
c1072 if { c962 }
c1072 if { c966 }
c1072 if { c970 }
c1072 if { c975 }
c1072 if { c980 }
c1072 if { c984 }
c1072 if { c989 }
c1072 if { c993 }
c1072 if { c996 }
c1072 if { c999 }
c1072 if { c1003 }
c1072 if { c1007 }
c1072 if { c1010 }
c1072 if { c1014 }
c1072 if { c1018 }
c1072 if { c1022 }
c1072 if { c1026 }
c1072 if { c1030 }
c1072 if { c1035 }
c1072 if { c1040 }
c1072 if { c1046 }
c1072 if { c1050 }
c1072 if { c1055 }
c1072 if { c1060 }
c1072 if { c1063 }
c1072 if { c1067 }
c1072 if { c1071 }
c1073 if { not c1072 }
c1074 if { c922; c1073 }
rule_23 if { c1074 }
c1075 if { input["role"] == "guest" }
c1076 if { input["action"] == "write" }
c1077 if { input["record_type"] == "system-config" }
c1078 if { c1075; c1076; c1077 }
c1079 if { input["action"] == "erase" }
c1080 if { input["record_type"] == "transaction-record" }
c1081 if { input["contains_pii"] == "true" }
c1082 if { c1079; c1080; c1081 }
c1083 if { input["action"] == "erase" }
c1084 if { input["record_type"] == "cdd-record" }
c1085 if { input["contains_pii"] == "true" }
c1086 if { input["legal_hold"] == "false" }
c1087 if { c1083; c1084; c1085; c1086 }
c1088 if { input["role"] == "data-subject" }
c1089 if { input["action"] == "read" }
c1090 if { input["record_type"] == "customer-file" }
c1091 if { input["contains_pii"] == "true" }
c1092 if { c1088; c1089; c1090; c1091 }
c1093 if { input["role"] == "data-subject" }
c1094 if { input["action"] == "read" }
c1095 if { input["record_type"] == "kyc-file" }
c1096 if { input["str_flag"] == "false" }
c1097 if { c1093; c1094; c1095; c1096 }
c1098 if { input["action"] == "log" }
c1099 if { input["contains_pii"] == "true" }
c1100 if { input["documented_purpose"] == "false" }
c1101 if { c1098; c1099; c1100 }
c1102 if { input["action"] == "purge" }
c1103 if { input["contains_pii"] == "true" }
c1104 if { input["retention_age_years"] > 2 }
c1105 if { c1102; c1103; c1104 }
c1106 if { input["action"] == "transmit" }
c1107 if { input["contains_pii"] == "true" }
c1108 if { input["legal_basis"] == "false" }
c1109 if { c1106; c1107; c1108 }
c1110 if { input["action"] == "erase" }
c1111 if { input["record_type"] == "trade-communication" }
c1112 if { input["contains_pii"] == "true" }
c1113 if { c1110; c1111; c1112 }
c1114 if { input["action"] == "erase" }
c1115 if { input["record_type"] == "order-record" }
c1116 if { input["contains_pii"] == "true" }
c1117 if { input["legal_hold"] == "false" }
c1118 if { c1114; c1115; c1116; c1117 }
c1119 if { input["action"] == "erase" }
c1120 if { input["record_type"] == "transaction-record" }
c1121 if { input["retention_age_years"] < 5 }
c1122 if { c1119; c1120; c1121 }
c1123 if { input["action"] == "erase" }
c1124 if { input["record_type"] == "cdd-record" }
c1125 if { input["legal_hold"] == "true" }
c1126 if { c1123; c1124; c1125 }
c1127 if { input["role"] == "data-subject" }
c1128 if { input["action"] == "read" }
c1129 if { input["record_type"] == "customer-file" }
c1130 if { input["str_flag"] == "true" }
c1131 if { c1127; c1128; c1129; c1130 }
c1132 if { input["role"] == "data-subject" }
c1133 if { input["action"] == "read" }
c1134 if { input["record_type"] == "kyc-file" }
c1135 if { input["str_flag"] == "true" }
c1136 if { c1132; c1133; c1134; c1135 }
c1137 if { input["role"] == "investigator" }
c1138 if { input["action"] == "display-full-pan" }
c1139 if { input["record_type"] == "cardholder-data" }
c1140 if { c1137; c1138; c1139 }
c1141 if { input["role"] == "investigator" }
c1142 if { input["action"] == "display-full-pan" }
c1143 if { input["record_type"] == "payment-card-record" }
c1144 if { input["legitimate_need"] == "true" }
c1145 if { c1141; c1142; c1143; c1144 }
c1146 if { input["action"] == "force-password-change" }
c1147 if { input["record_type"] == "svc-credential" }
c1148 if { input["sole_factor"] == "true" }
c1149 if { c1146; c1147; c1148 }
c1150 if { input["action"] == "log" }
c1151 if { input["record_type"] == "chd-access-event" }
c1152 if { c1150; c1151 }
c1153 if { input["action"] == "display-full-pan" }
c1154 if { input["record_type"] == "cardholder-data" }
c1155 if { c1153; c1154 }
c1156 if { input["action"] == "display-full-pan" }
c1157 if { input["record_type"] == "payment-card-record" }
c1158 if { input["legitimate_need"] == "false" }
c1159 if { c1156; c1157; c1158 }
c1160 if { input["action"] == "purge" }
c1161 if { input["record_type"] == "audit-workpaper" }
c1162 if { input["retention_age_years"] < 7 }
c1163 if { c1160; c1161; c1162 }
c1164 if { input["action"] == "transmit" }
c1165 if { input["record_type"] == "incident-report" }
c1166 if { c1164; c1165 }
c1167 if { input["action"] == "transmit" }
c1168 if { input["record_type"] == "major-incident-report" }
c1169 if { input["legal_basis"] == "true" }
c1170 if { c1167; c1168; c1169 }
c1171 if { input["action"] == "erase" }
c1172 if { input["record_type"] == "trade-communication" }
c1173 if { input["retention_age_years"] < 5 }
c1174 if { c1171; c1172; c1173 }
c1175 if { input["action"] == "erase" }
c1176 if { input["record_type"] == "order-record" }
c1177 if { input["legal_hold"] == "true" }
c1178 if { c1175; c1176; c1177 }
c1179 if { input["role"] == "compliance-officer" }
c1180 if { input["action"] == "read" }
c1181 if { input["record_type"] == "trade-communication" }
c1182 if { c1179; c1180; c1181 }
c1183 if { input["action"] == "initiate-payment" }
c1184 if { input["record_type"] == "payment-order" }
c1185 if { input["sole_factor"] == "true" }
c1186 if { c1183; c1184; c1185 }
c1187 if { input["action"] == "initiate-payment" }
c1188 if { input["record_type"] == "low-value-payment" }
c1189 if { input["sole_factor"] == "true" }
c1190 if { input["sca_exemption"] == "false" }
c1191 if { c1187; c1188; c1189; c1190 }
c1192 if { input["role"] == "tpp" }
c1193 if { input["action"] == "read" }
c1194 if { input["record_type"] == "account-data" }
c1195 if { input["legal_basis"] == "true" }
c1196 if { c1192; c1193; c1194; c1195 }
c1197 if { input["role"] == "tpp" }
c1198 if { input["action"] == "read" }
c1199 if { input["record_type"] == "payment-account" }
c1200 if { input["legal_basis"] == "true" }
c1201 if { input["qwac_valid"] == "true" }
c1202 if { c1197; c1198; c1199; c1200; c1201 }
c1203 if { input["role"] == "account-holder" }
c1204 if { input["action"] == "read" }
c1205 if { input["record_type"] == "payment-account" }
c1206 if { c1203; c1204; c1205 }
c1207 if { input["role"] == "tpp" }
c1208 if { input["action"] == "read" }
c1209 if { input["record_type"] == "account-data" }
c1210 if { input["qwac_valid"] == "false" }
c1211 if { c1207; c1208; c1209; c1210 }
c1212 if { input["role"] == "tpp" }
c1213 if { input["action"] == "read" }
c1214 if { input["record_type"] == "payment-account" }
c1215 if { input["qwac_valid"] == "false" }
c1216 if { c1212; c1213; c1214; c1215 }
c1217 if { input["action"] == "transmit" }
c1218 if { input["record_type"] == "significant-incident-notification" }
c1219 if { c1217; c1218 }
c1220 if { input["action"] == "transmit" }
c1221 if { input["record_type"] == "early-warning" }
c1222 if { input["legal_basis"] == "true" }
c1223 if { c1220; c1221; c1222 }
c1224 if { input["role"] == "ciso" }
c1225 if { input["action"] == "read" }
c1226 if { input["record_type"] == "significant-incident-notification" }
c1227 if { c1224; c1225; c1226 }
c1228 if { c1082 }
c1228 if { c1087 }
c1228 if { c1092 }
c1228 if { c1097 }
c1228 if { c1101 }
c1228 if { c1105 }
c1228 if { c1109 }
c1228 if { c1113 }
c1228 if { c1118 }
c1228 if { c1122 }
c1228 if { c1126 }
c1228 if { c1131 }
c1228 if { c1136 }
c1228 if { c1140 }
c1228 if { c1145 }
c1228 if { c1149 }
c1228 if { c1152 }
c1228 if { c1155 }
c1228 if { c1159 }
c1228 if { c1163 }
c1228 if { c1166 }
c1228 if { c1170 }
c1228 if { c1174 }
c1228 if { c1178 }
c1228 if { c1182 }
c1228 if { c1186 }
c1228 if { c1191 }
c1228 if { c1196 }
c1228 if { c1202 }
c1228 if { c1206 }
c1228 if { c1211 }
c1228 if { c1216 }
c1228 if { c1219 }
c1228 if { c1223 }
c1228 if { c1227 }
c1229 if { not c1228 }
c1230 if { c1078; c1229 }
rule_24 if { c1230 }
c1231 if { input["role"] == "customer" }
c1232 if { input["action"] == "initiate-payment" }
c1233 if { input["record_type"] == "payment-order" }
c1234 if { c1231; c1232; c1233 }
c1235 if { input["action"] == "erase" }
c1236 if { input["record_type"] == "transaction-record" }
c1237 if { input["contains_pii"] == "true" }
c1238 if { c1235; c1236; c1237 }
c1239 if { input["action"] == "erase" }
c1240 if { input["record_type"] == "cdd-record" }
c1241 if { input["contains_pii"] == "true" }
c1242 if { input["legal_hold"] == "false" }
c1243 if { c1239; c1240; c1241; c1242 }
c1244 if { input["role"] == "data-subject" }
c1245 if { input["action"] == "read" }
c1246 if { input["record_type"] == "customer-file" }
c1247 if { input["contains_pii"] == "true" }
c1248 if { c1244; c1245; c1246; c1247 }
c1249 if { input["role"] == "data-subject" }
c1250 if { input["action"] == "read" }
c1251 if { input["record_type"] == "kyc-file" }
c1252 if { input["str_flag"] == "false" }
c1253 if { c1249; c1250; c1251; c1252 }
c1254 if { input["action"] == "log" }
c1255 if { input["contains_pii"] == "true" }
c1256 if { input["documented_purpose"] == "false" }
c1257 if { c1254; c1255; c1256 }
c1258 if { input["action"] == "purge" }
c1259 if { input["contains_pii"] == "true" }
c1260 if { input["retention_age_years"] > 2 }
c1261 if { c1258; c1259; c1260 }
c1262 if { input["action"] == "transmit" }
c1263 if { input["contains_pii"] == "true" }
c1264 if { input["legal_basis"] == "false" }
c1265 if { c1262; c1263; c1264 }
c1266 if { input["action"] == "erase" }
c1267 if { input["record_type"] == "trade-communication" }
c1268 if { input["contains_pii"] == "true" }
c1269 if { c1266; c1267; c1268 }
c1270 if { input["action"] == "erase" }
c1271 if { input["record_type"] == "order-record" }
c1272 if { input["contains_pii"] == "true" }
c1273 if { input["legal_hold"] == "false" }
c1274 if { c1270; c1271; c1272; c1273 }
c1275 if { input["action"] == "erase" }
c1276 if { input["record_type"] == "transaction-record" }
c1277 if { input["retention_age_years"] < 5 }
c1278 if { c1275; c1276; c1277 }
c1279 if { input["action"] == "erase" }
c1280 if { input["record_type"] == "cdd-record" }
c1281 if { input["legal_hold"] == "true" }
c1282 if { c1279; c1280; c1281 }
c1283 if { input["role"] == "data-subject" }
c1284 if { input["action"] == "read" }
c1285 if { input["record_type"] == "customer-file" }
c1286 if { input["str_flag"] == "true" }
c1287 if { c1283; c1284; c1285; c1286 }
c1288 if { input["role"] == "data-subject" }
c1289 if { input["action"] == "read" }
c1290 if { input["record_type"] == "kyc-file" }
c1291 if { input["str_flag"] == "true" }
c1292 if { c1288; c1289; c1290; c1291 }
c1293 if { input["role"] == "investigator" }
c1294 if { input["action"] == "display-full-pan" }
c1295 if { input["record_type"] == "cardholder-data" }
c1296 if { c1293; c1294; c1295 }
c1297 if { input["role"] == "investigator" }
c1298 if { input["action"] == "display-full-pan" }
c1299 if { input["record_type"] == "payment-card-record" }
c1300 if { input["legitimate_need"] == "true" }
c1301 if { c1297; c1298; c1299; c1300 }
c1302 if { input["action"] == "force-password-change" }
c1303 if { input["record_type"] == "svc-credential" }
c1304 if { input["sole_factor"] == "true" }
c1305 if { c1302; c1303; c1304 }
c1306 if { input["action"] == "log" }
c1307 if { input["record_type"] == "chd-access-event" }
c1308 if { c1306; c1307 }
c1309 if { input["action"] == "display-full-pan" }
c1310 if { input["record_type"] == "cardholder-data" }
c1311 if { c1309; c1310 }
c1312 if { input["action"] == "display-full-pan" }
c1313 if { input["record_type"] == "payment-card-record" }
c1314 if { input["legitimate_need"] == "false" }
c1315 if { c1312; c1313; c1314 }
c1316 if { input["action"] == "purge" }
c1317 if { input["record_type"] == "audit-workpaper" }
c1318 if { input["retention_age_years"] < 7 }
c1319 if { c1316; c1317; c1318 }
c1320 if { input["action"] == "transmit" }
c1321 if { input["record_type"] == "incident-report" }
c1322 if { c1320; c1321 }
c1323 if { input["action"] == "transmit" }
c1324 if { input["record_type"] == "major-incident-report" }
c1325 if { input["legal_basis"] == "true" }
c1326 if { c1323; c1324; c1325 }
c1327 if { input["action"] == "erase" }
c1328 if { input["record_type"] == "trade-communication" }
c1329 if { input["retention_age_years"] < 5 }
c1330 if { c1327; c1328; c1329 }
c1331 if { input["action"] == "erase" }
c1332 if { input["record_type"] == "order-record" }
c1333 if { input["legal_hold"] == "true" }
c1334 if { c1331; c1332; c1333 }
c1335 if { input["role"] == "compliance-officer" }
c1336 if { input["action"] == "read" }
c1337 if { input["record_type"] == "trade-communication" }
c1338 if { c1335; c1336; c1337 }
c1339 if { input["action"] == "initiate-payment" }
c1340 if { input["record_type"] == "payment-order" }
c1341 if { input["sole_factor"] == "true" }
c1342 if { c1339; c1340; c1341 }
c1343 if { input["action"] == "initiate-payment" }
c1344 if { input["record_type"] == "low-value-payment" }
c1345 if { input["sole_factor"] == "true" }
c1346 if { input["sca_exemption"] == "false" }
c1347 if { c1343; c1344; c1345; c1346 }
c1348 if { input["role"] == "tpp" }
c1349 if { input["action"] == "read" }
c1350 if { input["record_type"] == "account-data" }
c1351 if { input["legal_basis"] == "true" }
c1352 if { c1348; c1349; c1350; c1351 }
c1353 if { input["role"] == "tpp" }
c1354 if { input["action"] == "read" }
c1355 if { input["record_type"] == "payment-account" }
c1356 if { input["legal_basis"] == "true" }
c1357 if { input["qwac_valid"] == "true" }
c1358 if { c1353; c1354; c1355; c1356; c1357 }
c1359 if { input["role"] == "account-holder" }
c1360 if { input["action"] == "read" }
c1361 if { input["record_type"] == "payment-account" }
c1362 if { c1359; c1360; c1361 }
c1363 if { input["role"] == "tpp" }
c1364 if { input["action"] == "read" }
c1365 if { input["record_type"] == "account-data" }
c1366 if { input["qwac_valid"] == "false" }
c1367 if { c1363; c1364; c1365; c1366 }
c1368 if { input["role"] == "tpp" }
c1369 if { input["action"] == "read" }
c1370 if { input["record_type"] == "payment-account" }
c1371 if { input["qwac_valid"] == "false" }
c1372 if { c1368; c1369; c1370; c1371 }
c1373 if { input["action"] == "transmit" }
c1374 if { input["record_type"] == "significant-incident-notification" }
c1375 if { c1373; c1374 }
c1376 if { input["action"] == "transmit" }
c1377 if { input["record_type"] == "early-warning" }
c1378 if { input["legal_basis"] == "true" }
c1379 if { c1376; c1377; c1378 }
c1380 if { input["role"] == "ciso" }
c1381 if { input["action"] == "read" }
c1382 if { input["record_type"] == "significant-incident-notification" }
c1383 if { c1380; c1381; c1382 }
c1384 if { c1238 }
c1384 if { c1243 }
c1384 if { c1248 }
c1384 if { c1253 }
c1384 if { c1257 }
c1384 if { c1261 }
c1384 if { c1265 }
c1384 if { c1269 }
c1384 if { c1274 }
c1384 if { c1278 }
c1384 if { c1282 }
c1384 if { c1287 }
c1384 if { c1292 }
c1384 if { c1296 }
c1384 if { c1301 }
c1384 if { c1305 }
c1384 if { c1308 }
c1384 if { c1311 }
c1384 if { c1315 }
c1384 if { c1319 }
c1384 if { c1322 }
c1384 if { c1326 }
c1384 if { c1330 }
c1384 if { c1334 }
c1384 if { c1338 }
c1384 if { c1342 }
c1384 if { c1347 }
c1384 if { c1352 }
c1384 if { c1358 }
c1384 if { c1362 }
c1384 if { c1367 }
c1384 if { c1372 }
c1384 if { c1375 }
c1384 if { c1379 }
c1384 if { c1383 }
c1385 if { not c1384 }
c1386 if { c1234; c1385 }
rule_25 if { c1386 }
c1387 if { input["role"] == "customer" }
c1388 if { input["action"] == "initiate-payment" }
c1389 if { input["record_type"] == "low-value-payment" }
c1390 if { input["sca_exemption"] == "true" }
c1391 if { c1387; c1388; c1389; c1390 }
c1392 if { input["action"] == "erase" }
c1393 if { input["record_type"] == "transaction-record" }
c1394 if { input["contains_pii"] == "true" }
c1395 if { c1392; c1393; c1394 }
c1396 if { input["action"] == "erase" }
c1397 if { input["record_type"] == "cdd-record" }
c1398 if { input["contains_pii"] == "true" }
c1399 if { input["legal_hold"] == "false" }
c1400 if { c1396; c1397; c1398; c1399 }
c1401 if { input["role"] == "data-subject" }
c1402 if { input["action"] == "read" }
c1403 if { input["record_type"] == "customer-file" }
c1404 if { input["contains_pii"] == "true" }
c1405 if { c1401; c1402; c1403; c1404 }
c1406 if { input["role"] == "data-subject" }
c1407 if { input["action"] == "read" }
c1408 if { input["record_type"] == "kyc-file" }
c1409 if { input["str_flag"] == "false" }
c1410 if { c1406; c1407; c1408; c1409 }
c1411 if { input["action"] == "log" }
c1412 if { input["contains_pii"] == "true" }
c1413 if { input["documented_purpose"] == "false" }
c1414 if { c1411; c1412; c1413 }
c1415 if { input["action"] == "purge" }
c1416 if { input["contains_pii"] == "true" }
c1417 if { input["retention_age_years"] > 2 }
c1418 if { c1415; c1416; c1417 }
c1419 if { input["action"] == "transmit" }
c1420 if { input["contains_pii"] == "true" }
c1421 if { input["legal_basis"] == "false" }
c1422 if { c1419; c1420; c1421 }
c1423 if { input["action"] == "erase" }
c1424 if { input["record_type"] == "trade-communication" }
c1425 if { input["contains_pii"] == "true" }
c1426 if { c1423; c1424; c1425 }
c1427 if { input["action"] == "erase" }
c1428 if { input["record_type"] == "order-record" }
c1429 if { input["contains_pii"] == "true" }
c1430 if { input["legal_hold"] == "false" }
c1431 if { c1427; c1428; c1429; c1430 }
c1432 if { input["action"] == "erase" }
c1433 if { input["record_type"] == "transaction-record" }
c1434 if { input["retention_age_years"] < 5 }
c1435 if { c1432; c1433; c1434 }
c1436 if { input["action"] == "erase" }
c1437 if { input["record_type"] == "cdd-record" }
c1438 if { input["legal_hold"] == "true" }
c1439 if { c1436; c1437; c1438 }
c1440 if { input["role"] == "data-subject" }
c1441 if { input["action"] == "read" }
c1442 if { input["record_type"] == "customer-file" }
c1443 if { input["str_flag"] == "true" }
c1444 if { c1440; c1441; c1442; c1443 }
c1445 if { input["role"] == "data-subject" }
c1446 if { input["action"] == "read" }
c1447 if { input["record_type"] == "kyc-file" }
c1448 if { input["str_flag"] == "true" }
c1449 if { c1445; c1446; c1447; c1448 }
c1450 if { input["role"] == "investigator" }
c1451 if { input["action"] == "display-full-pan" }
c1452 if { input["record_type"] == "cardholder-data" }
c1453 if { c1450; c1451; c1452 }
c1454 if { input["role"] == "investigator" }
c1455 if { input["action"] == "display-full-pan" }
c1456 if { input["record_type"] == "payment-card-record" }
c1457 if { input["legitimate_need"] == "true" }
c1458 if { c1454; c1455; c1456; c1457 }
c1459 if { input["action"] == "force-password-change" }
c1460 if { input["record_type"] == "svc-credential" }
c1461 if { input["sole_factor"] == "true" }
c1462 if { c1459; c1460; c1461 }
c1463 if { input["action"] == "log" }
c1464 if { input["record_type"] == "chd-access-event" }
c1465 if { c1463; c1464 }
c1466 if { input["action"] == "display-full-pan" }
c1467 if { input["record_type"] == "cardholder-data" }
c1468 if { c1466; c1467 }
c1469 if { input["action"] == "display-full-pan" }
c1470 if { input["record_type"] == "payment-card-record" }
c1471 if { input["legitimate_need"] == "false" }
c1472 if { c1469; c1470; c1471 }
c1473 if { input["action"] == "purge" }
c1474 if { input["record_type"] == "audit-workpaper" }
c1475 if { input["retention_age_years"] < 7 }
c1476 if { c1473; c1474; c1475 }
c1477 if { input["action"] == "transmit" }
c1478 if { input["record_type"] == "incident-report" }
c1479 if { c1477; c1478 }
c1480 if { input["action"] == "transmit" }
c1481 if { input["record_type"] == "major-incident-report" }
c1482 if { input["legal_basis"] == "true" }
c1483 if { c1480; c1481; c1482 }
c1484 if { input["action"] == "erase" }
c1485 if { input["record_type"] == "trade-communication" }
c1486 if { input["retention_age_years"] < 5 }
c1487 if { c1484; c1485; c1486 }
c1488 if { input["action"] == "erase" }
c1489 if { input["record_type"] == "order-record" }
c1490 if { input["legal_hold"] == "true" }
c1491 if { c1488; c1489; c1490 }
c1492 if { input["role"] == "compliance-officer" }
c1493 if { input["action"] == "read" }
c1494 if { input["record_type"] == "trade-communication" }
c1495 if { c1492; c1493; c1494 }
c1496 if { input["action"] == "initiate-payment" }
c1497 if { input["record_type"] == "payment-order" }
c1498 if { input["sole_factor"] == "true" }
c1499 if { c1496; c1497; c1498 }
c1500 if { input["action"] == "initiate-payment" }
c1501 if { input["record_type"] == "low-value-payment" }
c1502 if { input["sole_factor"] == "true" }
c1503 if { input["sca_exemption"] == "false" }
c1504 if { c1500; c1501; c1502; c1503 }
c1505 if { input["role"] == "tpp" }
c1506 if { input["action"] == "read" }
c1507 if { input["record_type"] == "account-data" }
c1508 if { input["legal_basis"] == "true" }
c1509 if { c1505; c1506; c1507; c1508 }
c1510 if { input["role"] == "tpp" }
c1511 if { input["action"] == "read" }
c1512 if { input["record_type"] == "payment-account" }
c1513 if { input["legal_basis"] == "true" }
c1514 if { input["qwac_valid"] == "true" }
c1515 if { c1510; c1511; c1512; c1513; c1514 }
c1516 if { input["role"] == "account-holder" }
c1517 if { input["action"] == "read" }
c1518 if { input["record_type"] == "payment-account" }
c1519 if { c1516; c1517; c1518 }
c1520 if { input["role"] == "tpp" }
c1521 if { input["action"] == "read" }
c1522 if { input["record_type"] == "account-data" }
c1523 if { input["qwac_valid"] == "false" }
c1524 if { c1520; c1521; c1522; c1523 }
c1525 if { input["role"] == "tpp" }
c1526 if { input["action"] == "read" }
c1527 if { input["record_type"] == "payment-account" }
c1528 if { input["qwac_valid"] == "false" }
c1529 if { c1525; c1526; c1527; c1528 }
c1530 if { input["action"] == "transmit" }
c1531 if { input["record_type"] == "significant-incident-notification" }
c1532 if { c1530; c1531 }
c1533 if { input["action"] == "transmit" }
c1534 if { input["record_type"] == "early-warning" }
c1535 if { input["legal_basis"] == "true" }
c1536 if { c1533; c1534; c1535 }
c1537 if { input["role"] == "ciso" }
c1538 if { input["action"] == "read" }
c1539 if { input["record_type"] == "significant-incident-notification" }
c1540 if { c1537; c1538; c1539 }
c1541 if { c1395 }
c1541 if { c1400 }
c1541 if { c1405 }
c1541 if { c1410 }
c1541 if { c1414 }
c1541 if { c1418 }
c1541 if { c1422 }
c1541 if { c1426 }
c1541 if { c1431 }
c1541 if { c1435 }
c1541 if { c1439 }
c1541 if { c1444 }
c1541 if { c1449 }
c1541 if { c1453 }
c1541 if { c1458 }
c1541 if { c1462 }
c1541 if { c1465 }
c1541 if { c1468 }
c1541 if { c1472 }
c1541 if { c1476 }
c1541 if { c1479 }
c1541 if { c1483 }
c1541 if { c1487 }
c1541 if { c1491 }
c1541 if { c1495 }
c1541 if { c1499 }
c1541 if { c1504 }
c1541 if { c1509 }
c1541 if { c1515 }
c1541 if { c1519 }
c1541 if { c1524 }
c1541 if { c1529 }
c1541 if { c1532 }
c1541 if { c1536 }
c1541 if { c1540 }
c1542 if { not c1541 }
c1543 if { c1391; c1542 }
rule_26 if { c1543 }
c1544 if { input["role"] == "data-subject" }
c1545 if { input["action"] == "read" }
c1546 if { input["record_type"] == "customer-file" }
c1547 if { input["contains_pii"] == "true" }
c1548 if { c1544; c1545; c1546; c1547 }
c1549 if { input["action"] == "erase" }
c1550 if { input["record_type"] == "transaction-record" }
c1551 if { input["contains_pii"] == "true" }
c1552 if { c1549; c1550; c1551 }
c1553 if { input["action"] == "erase" }
c1554 if { input["record_type"] == "cdd-record" }
c1555 if { input["contains_pii"] == "true" }
c1556 if { input["legal_hold"] == "false" }
c1557 if { c1553; c1554; c1555; c1556 }
c1558 if { input["role"] == "data-subject" }
c1559 if { input["action"] == "read" }
c1560 if { input["record_type"] == "customer-file" }
c1561 if { input["contains_pii"] == "true" }
c1562 if { c1558; c1559; c1560; c1561 }
c1563 if { input["role"] == "data-subject" }
c1564 if { input["action"] == "read" }
c1565 if { input["record_type"] == "kyc-file" }
c1566 if { input["str_flag"] == "false" }
c1567 if { c1563; c1564; c1565; c1566 }
c1568 if { input["action"] == "log" }
c1569 if { input["contains_pii"] == "true" }
c1570 if { input["documented_purpose"] == "false" }
c1571 if { c1568; c1569; c1570 }
c1572 if { input["action"] == "purge" }
c1573 if { input["contains_pii"] == "true" }
c1574 if { input["retention_age_years"] > 2 }
c1575 if { c1572; c1573; c1574 }
c1576 if { input["action"] == "transmit" }
c1577 if { input["contains_pii"] == "true" }
c1578 if { input["legal_basis"] == "false" }
c1579 if { c1576; c1577; c1578 }
c1580 if { input["action"] == "erase" }
c1581 if { input["record_type"] == "trade-communication" }
c1582 if { input["contains_pii"] == "true" }
c1583 if { c1580; c1581; c1582 }
c1584 if { input["action"] == "erase" }
c1585 if { input["record_type"] == "order-record" }
c1586 if { input["contains_pii"] == "true" }
c1587 if { input["legal_hold"] == "false" }
c1588 if { c1584; c1585; c1586; c1587 }
c1589 if { input["action"] == "erase" }
c1590 if { input["record_type"] == "transaction-record" }
c1591 if { input["retention_age_years"] < 5 }
c1592 if { c1589; c1590; c1591 }
c1593 if { input["action"] == "erase" }
c1594 if { input["record_type"] == "cdd-record" }
c1595 if { input["legal_hold"] == "true" }
c1596 if { c1593; c1594; c1595 }
c1597 if { input["role"] == "data-subject" }
c1598 if { input["action"] == "read" }
c1599 if { input["record_type"] == "customer-file" }
c1600 if { input["str_flag"] == "true" }
c1601 if { c1597; c1598; c1599; c1600 }
c1602 if { input["role"] == "data-subject" }
c1603 if { input["action"] == "read" }
c1604 if { input["record_type"] == "kyc-file" }
c1605 if { input["str_flag"] == "true" }
c1606 if { c1602; c1603; c1604; c1605 }
c1607 if { input["role"] == "investigator" }
c1608 if { input["action"] == "display-full-pan" }
c1609 if { input["record_type"] == "cardholder-data" }
c1610 if { c1607; c1608; c1609 }
c1611 if { input["role"] == "investigator" }
c1612 if { input["action"] == "display-full-pan" }
c1613 if { input["record_type"] == "payment-card-record" }
c1614 if { input["legitimate_need"] == "true" }
c1615 if { c1611; c1612; c1613; c1614 }
c1616 if { input["action"] == "force-password-change" }
c1617 if { input["record_type"] == "svc-credential" }
c1618 if { input["sole_factor"] == "true" }
c1619 if { c1616; c1617; c1618 }
c1620 if { input["action"] == "log" }
c1621 if { input["record_type"] == "chd-access-event" }
c1622 if { c1620; c1621 }
c1623 if { input["action"] == "display-full-pan" }
c1624 if { input["record_type"] == "cardholder-data" }
c1625 if { c1623; c1624 }
c1626 if { input["action"] == "display-full-pan" }
c1627 if { input["record_type"] == "payment-card-record" }
c1628 if { input["legitimate_need"] == "false" }
c1629 if { c1626; c1627; c1628 }
c1630 if { input["action"] == "purge" }
c1631 if { input["record_type"] == "audit-workpaper" }
c1632 if { input["retention_age_years"] < 7 }
c1633 if { c1630; c1631; c1632 }
c1634 if { input["action"] == "transmit" }
c1635 if { input["record_type"] == "incident-report" }
c1636 if { c1634; c1635 }
c1637 if { input["action"] == "transmit" }
c1638 if { input["record_type"] == "major-incident-report" }
c1639 if { input["legal_basis"] == "true" }
c1640 if { c1637; c1638; c1639 }
c1641 if { input["action"] == "erase" }
c1642 if { input["record_type"] == "trade-communication" }
c1643 if { input["retention_age_years"] < 5 }
c1644 if { c1641; c1642; c1643 }
c1645 if { input["action"] == "erase" }
c1646 if { input["record_type"] == "order-record" }
c1647 if { input["legal_hold"] == "true" }
c1648 if { c1645; c1646; c1647 }
c1649 if { input["role"] == "compliance-officer" }
c1650 if { input["action"] == "read" }
c1651 if { input["record_type"] == "trade-communication" }
c1652 if { c1649; c1650; c1651 }
c1653 if { input["action"] == "initiate-payment" }
c1654 if { input["record_type"] == "payment-order" }
c1655 if { input["sole_factor"] == "true" }
c1656 if { c1653; c1654; c1655 }
c1657 if { input["action"] == "initiate-payment" }
c1658 if { input["record_type"] == "low-value-payment" }
c1659 if { input["sole_factor"] == "true" }
c1660 if { input["sca_exemption"] == "false" }
c1661 if { c1657; c1658; c1659; c1660 }
c1662 if { input["role"] == "tpp" }
c1663 if { input["action"] == "read" }
c1664 if { input["record_type"] == "account-data" }
c1665 if { input["legal_basis"] == "true" }
c1666 if { c1662; c1663; c1664; c1665 }
c1667 if { input["role"] == "tpp" }
c1668 if { input["action"] == "read" }
c1669 if { input["record_type"] == "payment-account" }
c1670 if { input["legal_basis"] == "true" }
c1671 if { input["qwac_valid"] == "true" }
c1672 if { c1667; c1668; c1669; c1670; c1671 }
c1673 if { input["role"] == "account-holder" }
c1674 if { input["action"] == "read" }
c1675 if { input["record_type"] == "payment-account" }
c1676 if { c1673; c1674; c1675 }
c1677 if { input["role"] == "tpp" }
c1678 if { input["action"] == "read" }
c1679 if { input["record_type"] == "account-data" }
c1680 if { input["qwac_valid"] == "false" }
c1681 if { c1677; c1678; c1679; c1680 }
c1682 if { input["role"] == "tpp" }
c1683 if { input["action"] == "read" }
c1684 if { input["record_type"] == "payment-account" }
c1685 if { input["qwac_valid"] == "false" }
c1686 if { c1682; c1683; c1684; c1685 }
c1687 if { input["action"] == "transmit" }
c1688 if { input["record_type"] == "significant-incident-notification" }
c1689 if { c1687; c1688 }
c1690 if { input["action"] == "transmit" }
c1691 if { input["record_type"] == "early-warning" }
c1692 if { input["legal_basis"] == "true" }
c1693 if { c1690; c1691; c1692 }
c1694 if { input["role"] == "ciso" }
c1695 if { input["action"] == "read" }
c1696 if { input["record_type"] == "significant-incident-notification" }
c1697 if { c1694; c1695; c1696 }
c1698 if { c1552 }
c1698 if { c1557 }
c1698 if { c1562 }
c1698 if { c1567 }
c1698 if { c1571 }
c1698 if { c1575 }
c1698 if { c1579 }
c1698 if { c1583 }
c1698 if { c1588 }
c1698 if { c1592 }
c1698 if { c1596 }
c1698 if { c1601 }
c1698 if { c1606 }
c1698 if { c1610 }
c1698 if { c1615 }
c1698 if { c1619 }
c1698 if { c1622 }
c1698 if { c1625 }
c1698 if { c1629 }
c1698 if { c1633 }
c1698 if { c1636 }
c1698 if { c1640 }
c1698 if { c1644 }
c1698 if { c1648 }
c1698 if { c1652 }
c1698 if { c1656 }
c1698 if { c1661 }
c1698 if { c1666 }
c1698 if { c1672 }
c1698 if { c1676 }
c1698 if { c1681 }
c1698 if { c1686 }
c1698 if { c1689 }
c1698 if { c1693 }
c1698 if { c1697 }
c1699 if { not c1698 }
c1700 if { c1548; c1699 }
rule_27 if { c1700 }
c1701 if { input["role"] == "support-agent" }
c1702 if { input["action"] == "display-full-pan" }
c1703 if { input["record_type"] == "cardholder-data" }
c1704 if { c1701; c1702; c1703 }
c1705 if { input["action"] == "erase" }
c1706 if { input["record_type"] == "transaction-record" }
c1707 if { input["contains_pii"] == "true" }
c1708 if { c1705; c1706; c1707 }
c1709 if { input["action"] == "erase" }
c1710 if { input["record_type"] == "cdd-record" }
c1711 if { input["contains_pii"] == "true" }
c1712 if { input["legal_hold"] == "false" }
c1713 if { c1709; c1710; c1711; c1712 }
c1714 if { input["role"] == "data-subject" }
c1715 if { input["action"] == "read" }
c1716 if { input["record_type"] == "customer-file" }
c1717 if { input["contains_pii"] == "true" }
c1718 if { c1714; c1715; c1716; c1717 }
c1719 if { input["role"] == "data-subject" }
c1720 if { input["action"] == "read" }
c1721 if { input["record_type"] == "kyc-file" }
c1722 if { input["str_flag"] == "false" }
c1723 if { c1719; c1720; c1721; c1722 }
c1724 if { input["action"] == "log" }
c1725 if { input["contains_pii"] == "true" }
c1726 if { input["documented_purpose"] == "false" }
c1727 if { c1724; c1725; c1726 }
c1728 if { input["action"] == "purge" }
c1729 if { input["contains_pii"] == "true" }
c1730 if { input["retention_age_years"] > 2 }
c1731 if { c1728; c1729; c1730 }
c1732 if { input["action"] == "transmit" }
c1733 if { input["contains_pii"] == "true" }
c1734 if { input["legal_basis"] == "false" }
c1735 if { c1732; c1733; c1734 }
c1736 if { input["action"] == "erase" }
c1737 if { input["record_type"] == "trade-communication" }
c1738 if { input["contains_pii"] == "true" }
c1739 if { c1736; c1737; c1738 }
c1740 if { input["action"] == "erase" }
c1741 if { input["record_type"] == "order-record" }
c1742 if { input["contains_pii"] == "true" }
c1743 if { input["legal_hold"] == "false" }
c1744 if { c1740; c1741; c1742; c1743 }
c1745 if { input["action"] == "erase" }
c1746 if { input["record_type"] == "transaction-record" }
c1747 if { input["retention_age_years"] < 5 }
c1748 if { c1745; c1746; c1747 }
c1749 if { input["action"] == "erase" }
c1750 if { input["record_type"] == "cdd-record" }
c1751 if { input["legal_hold"] == "true" }
c1752 if { c1749; c1750; c1751 }
c1753 if { input["role"] == "data-subject" }
c1754 if { input["action"] == "read" }
c1755 if { input["record_type"] == "customer-file" }
c1756 if { input["str_flag"] == "true" }
c1757 if { c1753; c1754; c1755; c1756 }
c1758 if { input["role"] == "data-subject" }
c1759 if { input["action"] == "read" }
c1760 if { input["record_type"] == "kyc-file" }
c1761 if { input["str_flag"] == "true" }
c1762 if { c1758; c1759; c1760; c1761 }
c1763 if { input["role"] == "investigator" }
c1764 if { input["action"] == "display-full-pan" }
c1765 if { input["record_type"] == "cardholder-data" }
c1766 if { c1763; c1764; c1765 }
c1767 if { input["role"] == "investigator" }
c1768 if { input["action"] == "display-full-pan" }
c1769 if { input["record_type"] == "payment-card-record" }
c1770 if { input["legitimate_need"] == "true" }
c1771 if { c1767; c1768; c1769; c1770 }
c1772 if { input["action"] == "force-password-change" }
c1773 if { input["record_type"] == "svc-credential" }
c1774 if { input["sole_factor"] == "true" }
c1775 if { c1772; c1773; c1774 }
c1776 if { input["action"] == "log" }
c1777 if { input["record_type"] == "chd-access-event" }
c1778 if { c1776; c1777 }
c1779 if { input["action"] == "display-full-pan" }
c1780 if { input["record_type"] == "cardholder-data" }
c1781 if { c1779; c1780 }
c1782 if { input["action"] == "display-full-pan" }
c1783 if { input["record_type"] == "payment-card-record" }
c1784 if { input["legitimate_need"] == "false" }
c1785 if { c1782; c1783; c1784 }
c1786 if { input["action"] == "purge" }
c1787 if { input["record_type"] == "audit-workpaper" }
c1788 if { input["retention_age_years"] < 7 }
c1789 if { c1786; c1787; c1788 }
c1790 if { input["action"] == "transmit" }
c1791 if { input["record_type"] == "incident-report" }
c1792 if { c1790; c1791 }
c1793 if { input["action"] == "transmit" }
c1794 if { input["record_type"] == "major-incident-report" }
c1795 if { input["legal_basis"] == "true" }
c1796 if { c1793; c1794; c1795 }
c1797 if { input["action"] == "erase" }
c1798 if { input["record_type"] == "trade-communication" }
c1799 if { input["retention_age_years"] < 5 }
c1800 if { c1797; c1798; c1799 }
c1801 if { input["action"] == "erase" }
c1802 if { input["record_type"] == "order-record" }
c1803 if { input["legal_hold"] == "true" }
c1804 if { c1801; c1802; c1803 }
c1805 if { input["role"] == "compliance-officer" }
c1806 if { input["action"] == "read" }
c1807 if { input["record_type"] == "trade-communication" }
c1808 if { c1805; c1806; c1807 }
c1809 if { input["action"] == "initiate-payment" }
c1810 if { input["record_type"] == "payment-order" }
c1811 if { input["sole_factor"] == "true" }
c1812 if { c1809; c1810; c1811 }
c1813 if { input["action"] == "initiate-payment" }
c1814 if { input["record_type"] == "low-value-payment" }
c1815 if { input["sole_factor"] == "true" }
c1816 if { input["sca_exemption"] == "false" }
c1817 if { c1813; c1814; c1815; c1816 }
c1818 if { input["role"] == "tpp" }
c1819 if { input["action"] == "read" }
c1820 if { input["record_type"] == "account-data" }
c1821 if { input["legal_basis"] == "true" }
c1822 if { c1818; c1819; c1820; c1821 }
c1823 if { input["role"] == "tpp" }
c1824 if { input["action"] == "read" }
c1825 if { input["record_type"] == "payment-account" }
c1826 if { input["legal_basis"] == "true" }
c1827 if { input["qwac_valid"] == "true" }
c1828 if { c1823; c1824; c1825; c1826; c1827 }
c1829 if { input["role"] == "account-holder" }
c1830 if { input["action"] == "read" }
c1831 if { input["record_type"] == "payment-account" }
c1832 if { c1829; c1830; c1831 }
c1833 if { input["role"] == "tpp" }
c1834 if { input["action"] == "read" }
c1835 if { input["record_type"] == "account-data" }
c1836 if { input["qwac_valid"] == "false" }
c1837 if { c1833; c1834; c1835; c1836 }
c1838 if { input["role"] == "tpp" }
c1839 if { input["action"] == "read" }
c1840 if { input["record_type"] == "payment-account" }
c1841 if { input["qwac_valid"] == "false" }
c1842 if { c1838; c1839; c1840; c1841 }
c1843 if { input["action"] == "transmit" }
c1844 if { input["record_type"] == "significant-incident-notification" }
c1845 if { c1843; c1844 }
c1846 if { input["action"] == "transmit" }
c1847 if { input["record_type"] == "early-warning" }
c1848 if { input["legal_basis"] == "true" }
c1849 if { c1846; c1847; c1848 }
c1850 if { input["role"] == "ciso" }
c1851 if { input["action"] == "read" }
c1852 if { input["record_type"] == "significant-incident-notification" }
c1853 if { c1850; c1851; c1852 }
c1854 if { c1708 }
c1854 if { c1713 }
c1854 if { c1718 }
c1854 if { c1723 }
c1854 if { c1727 }
c1854 if { c1731 }
c1854 if { c1735 }
c1854 if { c1739 }
c1854 if { c1744 }
c1854 if { c1748 }
c1854 if { c1752 }
c1854 if { c1757 }
c1854 if { c1762 }
c1854 if { c1766 }
c1854 if { c1771 }
c1854 if { c1775 }
c1854 if { c1778 }
c1854 if { c1781 }
c1854 if { c1785 }
c1854 if { c1789 }
c1854 if { c1792 }
c1854 if { c1796 }
c1854 if { c1800 }
c1854 if { c1804 }
c1854 if { c1808 }
c1854 if { c1812 }
c1854 if { c1817 }
c1854 if { c1822 }
c1854 if { c1828 }
c1854 if { c1832 }
c1854 if { c1837 }
c1854 if { c1842 }
c1854 if { c1845 }
c1854 if { c1849 }
c1854 if { c1853 }
c1855 if { not c1854 }
c1856 if { c1704; c1855 }
rule_28 if { c1856 }
c1857 if { input["role"] == "hr-manager" }
c1858 if { input["action"] == "write" }
c1859 if { input["record_type"] == "leave-request" }
c1860 if { c1857; c1858; c1859 }
c1861 if { input["action"] == "erase" }
c1862 if { input["record_type"] == "transaction-record" }
c1863 if { input["contains_pii"] == "true" }
c1864 if { c1861; c1862; c1863 }
c1865 if { input["action"] == "erase" }
c1866 if { input["record_type"] == "cdd-record" }
c1867 if { input["contains_pii"] == "true" }
c1868 if { input["legal_hold"] == "false" }
c1869 if { c1865; c1866; c1867; c1868 }
c1870 if { input["role"] == "data-subject" }
c1871 if { input["action"] == "read" }
c1872 if { input["record_type"] == "customer-file" }
c1873 if { input["contains_pii"] == "true" }
c1874 if { c1870; c1871; c1872; c1873 }
c1875 if { input["role"] == "data-subject" }
c1876 if { input["action"] == "read" }
c1877 if { input["record_type"] == "kyc-file" }
c1878 if { input["str_flag"] == "false" }
c1879 if { c1875; c1876; c1877; c1878 }
c1880 if { input["action"] == "log" }
c1881 if { input["contains_pii"] == "true" }
c1882 if { input["documented_purpose"] == "false" }
c1883 if { c1880; c1881; c1882 }
c1884 if { input["action"] == "purge" }
c1885 if { input["contains_pii"] == "true" }
c1886 if { input["retention_age_years"] > 2 }
c1887 if { c1884; c1885; c1886 }
c1888 if { input["action"] == "transmit" }
c1889 if { input["contains_pii"] == "true" }
c1890 if { input["legal_basis"] == "false" }
c1891 if { c1888; c1889; c1890 }
c1892 if { input["action"] == "erase" }
c1893 if { input["record_type"] == "trade-communication" }
c1894 if { input["contains_pii"] == "true" }
c1895 if { c1892; c1893; c1894 }
c1896 if { input["action"] == "erase" }
c1897 if { input["record_type"] == "order-record" }
c1898 if { input["contains_pii"] == "true" }
c1899 if { input["legal_hold"] == "false" }
c1900 if { c1896; c1897; c1898; c1899 }
c1901 if { input["action"] == "erase" }
c1902 if { input["record_type"] == "transaction-record" }
c1903 if { input["retention_age_years"] < 5 }
c1904 if { c1901; c1902; c1903 }
c1905 if { input["action"] == "erase" }
c1906 if { input["record_type"] == "cdd-record" }
c1907 if { input["legal_hold"] == "true" }
c1908 if { c1905; c1906; c1907 }
c1909 if { input["role"] == "data-subject" }
c1910 if { input["action"] == "read" }
c1911 if { input["record_type"] == "customer-file" }
c1912 if { input["str_flag"] == "true" }
c1913 if { c1909; c1910; c1911; c1912 }
c1914 if { input["role"] == "data-subject" }
c1915 if { input["action"] == "read" }
c1916 if { input["record_type"] == "kyc-file" }
c1917 if { input["str_flag"] == "true" }
c1918 if { c1914; c1915; c1916; c1917 }
c1919 if { input["role"] == "investigator" }
c1920 if { input["action"] == "display-full-pan" }
c1921 if { input["record_type"] == "cardholder-data" }
c1922 if { c1919; c1920; c1921 }
c1923 if { input["role"] == "investigator" }
c1924 if { input["action"] == "display-full-pan" }
c1925 if { input["record_type"] == "payment-card-record" }
c1926 if { input["legitimate_need"] == "true" }
c1927 if { c1923; c1924; c1925; c1926 }
c1928 if { input["action"] == "force-password-change" }
c1929 if { input["record_type"] == "svc-credential" }
c1930 if { input["sole_factor"] == "true" }
c1931 if { c1928; c1929; c1930 }
c1932 if { input["action"] == "log" }
c1933 if { input["record_type"] == "chd-access-event" }
c1934 if { c1932; c1933 }
c1935 if { input["action"] == "display-full-pan" }
c1936 if { input["record_type"] == "cardholder-data" }
c1937 if { c1935; c1936 }
c1938 if { input["action"] == "display-full-pan" }
c1939 if { input["record_type"] == "payment-card-record" }
c1940 if { input["legitimate_need"] == "false" }
c1941 if { c1938; c1939; c1940 }
c1942 if { input["action"] == "purge" }
c1943 if { input["record_type"] == "audit-workpaper" }
c1944 if { input["retention_age_years"] < 7 }
c1945 if { c1942; c1943; c1944 }
c1946 if { input["action"] == "transmit" }
c1947 if { input["record_type"] == "incident-report" }
c1948 if { c1946; c1947 }
c1949 if { input["action"] == "transmit" }
c1950 if { input["record_type"] == "major-incident-report" }
c1951 if { input["legal_basis"] == "true" }
c1952 if { c1949; c1950; c1951 }
c1953 if { input["action"] == "erase" }
c1954 if { input["record_type"] == "trade-communication" }
c1955 if { input["retention_age_years"] < 5 }
c1956 if { c1953; c1954; c1955 }
c1957 if { input["action"] == "erase" }
c1958 if { input["record_type"] == "order-record" }
c1959 if { input["legal_hold"] == "true" }
c1960 if { c1957; c1958; c1959 }
c1961 if { input["role"] == "compliance-officer" }
c1962 if { input["action"] == "read" }
c1963 if { input["record_type"] == "trade-communication" }
c1964 if { c1961; c1962; c1963 }
c1965 if { input["action"] == "initiate-payment" }
c1966 if { input["record_type"] == "payment-order" }
c1967 if { input["sole_factor"] == "true" }
c1968 if { c1965; c1966; c1967 }
c1969 if { input["action"] == "initiate-payment" }
c1970 if { input["record_type"] == "low-value-payment" }
c1971 if { input["sole_factor"] == "true" }
c1972 if { input["sca_exemption"] == "false" }
c1973 if { c1969; c1970; c1971; c1972 }
c1974 if { input["role"] == "tpp" }
c1975 if { input["action"] == "read" }
c1976 if { input["record_type"] == "account-data" }
c1977 if { input["legal_basis"] == "true" }
c1978 if { c1974; c1975; c1976; c1977 }
c1979 if { input["role"] == "tpp" }
c1980 if { input["action"] == "read" }
c1981 if { input["record_type"] == "payment-account" }
c1982 if { input["legal_basis"] == "true" }
c1983 if { input["qwac_valid"] == "true" }
c1984 if { c1979; c1980; c1981; c1982; c1983 }
c1985 if { input["role"] == "account-holder" }
c1986 if { input["action"] == "read" }
c1987 if { input["record_type"] == "payment-account" }
c1988 if { c1985; c1986; c1987 }
c1989 if { input["role"] == "tpp" }
c1990 if { input["action"] == "read" }
c1991 if { input["record_type"] == "account-data" }
c1992 if { input["qwac_valid"] == "false" }
c1993 if { c1989; c1990; c1991; c1992 }
c1994 if { input["role"] == "tpp" }
c1995 if { input["action"] == "read" }
c1996 if { input["record_type"] == "payment-account" }
c1997 if { input["qwac_valid"] == "false" }
c1998 if { c1994; c1995; c1996; c1997 }
c1999 if { input["action"] == "transmit" }
c2000 if { input["record_type"] == "significant-incident-notification" }
c2001 if { c1999; c2000 }
c2002 if { input["action"] == "transmit" }
c2003 if { input["record_type"] == "early-warning" }
c2004 if { input["legal_basis"] == "true" }
c2005 if { c2002; c2003; c2004 }
c2006 if { input["role"] == "ciso" }
c2007 if { input["action"] == "read" }
c2008 if { input["record_type"] == "significant-incident-notification" }
c2009 if { c2006; c2007; c2008 }
c2010 if { c1864 }
c2010 if { c1869 }
c2010 if { c1874 }
c2010 if { c1879 }
c2010 if { c1883 }
c2010 if { c1887 }
c2010 if { c1891 }
c2010 if { c1895 }
c2010 if { c1900 }
c2010 if { c1904 }
c2010 if { c1908 }
c2010 if { c1913 }
c2010 if { c1918 }
c2010 if { c1922 }
c2010 if { c1927 }
c2010 if { c1931 }
c2010 if { c1934 }
c2010 if { c1937 }
c2010 if { c1941 }
c2010 if { c1945 }
c2010 if { c1948 }
c2010 if { c1952 }
c2010 if { c1956 }
c2010 if { c1960 }
c2010 if { c1964 }
c2010 if { c1968 }
c2010 if { c1973 }
c2010 if { c1978 }
c2010 if { c1984 }
c2010 if { c1988 }
c2010 if { c1993 }
c2010 if { c1998 }
c2010 if { c2001 }
c2010 if { c2005 }
c2010 if { c2009 }
c2011 if { not c2010 }
c2012 if { c1860; c2011 }
rule_29 if { c2012 }
c2013 if { input["action"] == "erase" }
c2014 if { input["record_type"] == "trade-communication" }
c2015 if { input["retention_age_years"] < 5 }
c2016 if { c2013; c2014; c2015 }
rule_30 if { c2016 }
c2017 if { input["action"] == "erase" }
c2018 if { input["record_type"] == "order-record" }
c2019 if { input["legal_hold"] == "true" }
c2020 if { c2017; c2018; c2019 }
rule_31 if { c2020 }
c2021 if { input["role"] == "compliance-officer" }
c2022 if { input["action"] == "read" }
c2023 if { input["record_type"] == "trade-communication" }
c2024 if { c2021; c2022; c2023 }
rule_32 if { c2024 }
c2025 if { input["action"] == "initiate-payment" }
c2026 if { input["record_type"] == "payment-order" }
c2027 if { input["sole_factor"] == "true" }
c2028 if { c2025; c2026; c2027 }
c2029 if { input["role"] == "tpp" }
c2030 if { input["action"] == "read" }
c2031 if { input["record_type"] == "account-data" }
c2032 if { input["qwac_valid"] == "false" }
c2033 if { c2029; c2030; c2031; c2032 }
c2034 if { input["role"] == "tpp" }
c2035 if { input["action"] == "read" }
c2036 if { input["record_type"] == "payment-account" }
c2037 if { input["qwac_valid"] == "false" }
c2038 if { c2034; c2035; c2036; c2037 }
c2039 if { c2033 }
c2039 if { c2038 }
c2040 if { not c2039 }
c2041 if { c2028; c2040 }
rule_33 if { c2041 }
c2042 if { input["action"] == "initiate-payment" }
c2043 if { input["record_type"] == "low-value-payment" }
c2044 if { input["sole_factor"] == "true" }
c2045 if { input["sca_exemption"] == "false" }
c2046 if { c2042; c2043; c2044; c2045 }
c2047 if { input["role"] == "tpp" }
c2048 if { input["action"] == "read" }
c2049 if { input["record_type"] == "account-data" }
c2050 if { input["qwac_valid"] == "false" }
c2051 if { c2047; c2048; c2049; c2050 }
c2052 if { input["role"] == "tpp" }
c2053 if { input["action"] == "read" }
c2054 if { input["record_type"] == "payment-account" }
c2055 if { input["qwac_valid"] == "false" }
c2056 if { c2052; c2053; c2054; c2055 }
c2057 if { c2051 }
c2057 if { c2056 }
c2058 if { not c2057 }
c2059 if { c2046; c2058 }
rule_34 if { c2059 }
c2060 if { input["role"] == "tpp" }
c2061 if { input["action"] == "read" }
c2062 if { input["record_type"] == "account-data" }
c2063 if { input["legal_basis"] == "true" }
c2064 if { c2060; c2061; c2062; c2063 }
c2065 if { input["role"] == "tpp" }
c2066 if { input["action"] == "read" }
c2067 if { input["record_type"] == "account-data" }
c2068 if { input["qwac_valid"] == "false" }
c2069 if { c2065; c2066; c2067; c2068 }
c2070 if { input["role"] == "tpp" }
c2071 if { input["action"] == "read" }
c2072 if { input["record_type"] == "payment-account" }
c2073 if { input["qwac_valid"] == "false" }
c2074 if { c2070; c2071; c2072; c2073 }
c2075 if { c2069 }
c2075 if { c2074 }
c2076 if { not c2075 }
c2077 if { c2064; c2076 }
rule_35 if { c2077 }
c2078 if { input["role"] == "tpp" }
c2079 if { input["action"] == "read" }
c2080 if { input["record_type"] == "payment-account" }
c2081 if { input["legal_basis"] == "true" }
c2082 if { input["qwac_valid"] == "true" }
c2083 if { c2078; c2079; c2080; c2081; c2082 }
c2084 if { input["role"] == "tpp" }
c2085 if { input["action"] == "read" }
c2086 if { input["record_type"] == "account-data" }
c2087 if { input["qwac_valid"] == "false" }
c2088 if { c2084; c2085; c2086; c2087 }
c2089 if { input["role"] == "tpp" }
c2090 if { input["action"] == "read" }
c2091 if { input["record_type"] == "payment-account" }
c2092 if { input["qwac_valid"] == "false" }
c2093 if { c2089; c2090; c2091; c2092 }
c2094 if { c2088 }
c2094 if { c2093 }
c2095 if { not c2094 }
c2096 if { c2083; c2095 }
rule_36 if { c2096 }
c2097 if { input["role"] == "account-holder" }
c2098 if { input["action"] == "read" }
c2099 if { input["record_type"] == "payment-account" }
c2100 if { c2097; c2098; c2099 }
c2101 if { input["role"] == "tpp" }
c2102 if { input["action"] == "read" }
c2103 if { input["record_type"] == "account-data" }
c2104 if { input["qwac_valid"] == "false" }
c2105 if { c2101; c2102; c2103; c2104 }
c2106 if { input["role"] == "tpp" }
c2107 if { input["action"] == "read" }
c2108 if { input["record_type"] == "payment-account" }
c2109 if { input["qwac_valid"] == "false" }
c2110 if { c2106; c2107; c2108; c2109 }
c2111 if { c2105 }
c2111 if { c2110 }
c2112 if { not c2111 }
c2113 if { c2100; c2112 }
rule_37 if { c2113 }
c2114 if { input["role"] == "tpp" }
c2115 if { input["action"] == "read" }
c2116 if { input["record_type"] == "account-data" }
c2117 if { input["qwac_valid"] == "false" }
c2118 if { c2114; c2115; c2116; c2117 }
rule_38 if { c2118 }
c2119 if { input["role"] == "tpp" }
c2120 if { input["action"] == "read" }
c2121 if { input["record_type"] == "payment-account" }
c2122 if { input["qwac_valid"] == "false" }
c2123 if { c2119; c2120; c2121; c2122 }
rule_39 if { c2123 }
c2124 if { input["action"] == "erase" }
c2125 if { input["record_type"] == "wire-transfer-record" }
c2126 if { input["retention_age_years"] < 5 }
c2127 if { c2124; c2125; c2126 }
rule_40 if { c2127 }
c2128 if { input["action"] == "erase" }
c2129 if { input["record_type"] == "consumer-account-record" }
c2130 if { input["legal_hold"] == "true" }
c2131 if { c2128; c2129; c2130 }
rule_41 if { c2131 }
c2132 if { input["role"] == "investigator" }
c2133 if { input["action"] == "read" }
c2134 if { input["record_type"] == "wire-transfer-record" }
c2135 if { c2132; c2133; c2134 }
rule_42 if { c2135 }
c2136 if { input["action"] == "erase" }
c2137 if { input["record_type"] == "wire-transfer-record" }
c2138 if { input["contains_pii"] == "true" }
c2139 if { c2136; c2137; c2138 }
c2140 if { input["action"] == "erase" }
c2141 if { input["record_type"] == "wire-transfer-record" }
c2142 if { input["retention_age_years"] < 5 }
c2143 if { c2140; c2141; c2142 }
c2144 if { input["action"] == "erase" }
c2145 if { input["record_type"] == "consumer-account-record" }
c2146 if { input["legal_hold"] == "true" }
c2147 if { c2144; c2145; c2146 }
c2148 if { input["role"] == "investigator" }
c2149 if { input["action"] == "read" }
c2150 if { input["record_type"] == "wire-transfer-record" }
c2151 if { c2148; c2149; c2150 }
c2152 if { c2143 }
c2152 if { c2147 }
c2152 if { c2151 }
c2153 if { not c2152 }
c2154 if { c2139; c2153 }
rule_43 if { c2154 }
c2155 if { input["action"] == "erase" }
c2156 if { input["record_type"] == "consumer-account-record" }
c2157 if { input["contains_pii"] == "true" }
c2158 if { input["legal_hold"] == "false" }
c2159 if { c2155; c2156; c2157; c2158 }
c2160 if { input["action"] == "erase" }
c2161 if { input["record_type"] == "wire-transfer-record" }
c2162 if { input["retention_age_years"] < 5 }
c2163 if { c2160; c2161; c2162 }
c2164 if { input["action"] == "erase" }
c2165 if { input["record_type"] == "consumer-account-record" }
c2166 if { input["legal_hold"] == "true" }
c2167 if { c2164; c2165; c2166 }
c2168 if { input["role"] == "investigator" }
c2169 if { input["action"] == "read" }
c2170 if { input["record_type"] == "wire-transfer-record" }
c2171 if { c2168; c2169; c2170 }
c2172 if { c2163 }
c2172 if { c2167 }
c2172 if { c2171 }
c2173 if { not c2172 }
c2174 if { c2159; c2173 }
rule_44 if { c2174 }
c2175 if { input["role"] == "data-subject" }
c2176 if { input["action"] == "read" }
c2177 if { input["record_type"] == "consumer-account-record" }
c2178 if { c2175; c2176; c2177 }
c2179 if { input["action"] == "erase" }
c2180 if { input["record_type"] == "wire-transfer-record" }
c2181 if { input["retention_age_years"] < 5 }
c2182 if { c2179; c2180; c2181 }
c2183 if { input["action"] == "erase" }
c2184 if { input["record_type"] == "consumer-account-record" }
c2185 if { input["legal_hold"] == "true" }
c2186 if { c2183; c2184; c2185 }
c2187 if { input["role"] == "investigator" }
c2188 if { input["action"] == "read" }
c2189 if { input["record_type"] == "wire-transfer-record" }
c2190 if { c2187; c2188; c2189 }
c2191 if { c2182 }
c2191 if { c2186 }
c2191 if { c2190 }
c2192 if { not c2191 }
c2193 if { c2178; c2192 }
rule_45 if { c2193 }
c2194 if { input["action"] == "log" }
c2195 if { input["record_type"] == "admin-activity" }
c2196 if { c2194; c2195 }
c2197 if { input["action"] == "erase" }
c2198 if { input["record_type"] == "transaction-record" }
c2199 if { input["contains_pii"] == "true" }
c2200 if { c2197; c2198; c2199 }
c2201 if { input["action"] == "erase" }
c2202 if { input["record_type"] == "cdd-record" }
c2203 if { input["contains_pii"] == "true" }
c2204 if { input["legal_hold"] == "false" }
c2205 if { c2201; c2202; c2203; c2204 }
c2206 if { input["role"] == "data-subject" }
c2207 if { input["action"] == "read" }
c2208 if { input["record_type"] == "customer-file" }
c2209 if { input["contains_pii"] == "true" }
c2210 if { c2206; c2207; c2208; c2209 }
c2211 if { input["role"] == "data-subject" }
c2212 if { input["action"] == "read" }
c2213 if { input["record_type"] == "kyc-file" }
c2214 if { input["str_flag"] == "false" }
c2215 if { c2211; c2212; c2213; c2214 }
c2216 if { input["action"] == "log" }
c2217 if { input["contains_pii"] == "true" }
c2218 if { input["documented_purpose"] == "false" }
c2219 if { c2216; c2217; c2218 }
c2220 if { input["action"] == "purge" }
c2221 if { input["contains_pii"] == "true" }
c2222 if { input["retention_age_years"] > 2 }
c2223 if { c2220; c2221; c2222 }
c2224 if { input["action"] == "transmit" }
c2225 if { input["contains_pii"] == "true" }
c2226 if { input["legal_basis"] == "false" }
c2227 if { c2224; c2225; c2226 }
c2228 if { input["action"] == "erase" }
c2229 if { input["record_type"] == "trade-communication" }
c2230 if { input["contains_pii"] == "true" }
c2231 if { c2228; c2229; c2230 }
c2232 if { input["action"] == "erase" }
c2233 if { input["record_type"] == "order-record" }
c2234 if { input["contains_pii"] == "true" }
c2235 if { input["legal_hold"] == "false" }
c2236 if { c2232; c2233; c2234; c2235 }
c2237 if { input["action"] == "erase" }
c2238 if { input["record_type"] == "transaction-record" }
c2239 if { input["retention_age_years"] < 5 }
c2240 if { c2237; c2238; c2239 }
c2241 if { input["action"] == "erase" }
c2242 if { input["record_type"] == "cdd-record" }
c2243 if { input["legal_hold"] == "true" }
c2244 if { c2241; c2242; c2243 }
c2245 if { input["role"] == "data-subject" }
c2246 if { input["action"] == "read" }
c2247 if { input["record_type"] == "customer-file" }
c2248 if { input["str_flag"] == "true" }
c2249 if { c2245; c2246; c2247; c2248 }
c2250 if { input["role"] == "data-subject" }
c2251 if { input["action"] == "read" }
c2252 if { input["record_type"] == "kyc-file" }
c2253 if { input["str_flag"] == "true" }
c2254 if { c2250; c2251; c2252; c2253 }
c2255 if { input["role"] == "investigator" }
c2256 if { input["action"] == "display-full-pan" }
c2257 if { input["record_type"] == "cardholder-data" }
c2258 if { c2255; c2256; c2257 }
c2259 if { input["role"] == "investigator" }
c2260 if { input["action"] == "display-full-pan" }
c2261 if { input["record_type"] == "payment-card-record" }
c2262 if { input["legitimate_need"] == "true" }
c2263 if { c2259; c2260; c2261; c2262 }
c2264 if { input["action"] == "force-password-change" }
c2265 if { input["record_type"] == "svc-credential" }
c2266 if { input["sole_factor"] == "true" }
c2267 if { c2264; c2265; c2266 }
c2268 if { input["action"] == "log" }
c2269 if { input["record_type"] == "chd-access-event" }
c2270 if { c2268; c2269 }
c2271 if { input["action"] == "display-full-pan" }
c2272 if { input["record_type"] == "cardholder-data" }
c2273 if { c2271; c2272 }
c2274 if { input["action"] == "display-full-pan" }
c2275 if { input["record_type"] == "payment-card-record" }
c2276 if { input["legitimate_need"] == "false" }
c2277 if { c2274; c2275; c2276 }
c2278 if { input["action"] == "purge" }
c2279 if { input["record_type"] == "audit-workpaper" }
c2280 if { input["retention_age_years"] < 7 }
c2281 if { c2278; c2279; c2280 }
c2282 if { input["action"] == "transmit" }
c2283 if { input["record_type"] == "incident-report" }
c2284 if { c2282; c2283 }
c2285 if { input["action"] == "transmit" }
c2286 if { input["record_type"] == "major-incident-report" }
c2287 if { input["legal_basis"] == "true" }
c2288 if { c2285; c2286; c2287 }
c2289 if { input["action"] == "erase" }
c2290 if { input["record_type"] == "trade-communication" }
c2291 if { input["retention_age_years"] < 5 }
c2292 if { c2289; c2290; c2291 }
c2293 if { input["action"] == "erase" }
c2294 if { input["record_type"] == "order-record" }
c2295 if { input["legal_hold"] == "true" }
c2296 if { c2293; c2294; c2295 }
c2297 if { input["role"] == "compliance-officer" }
c2298 if { input["action"] == "read" }
c2299 if { input["record_type"] == "trade-communication" }
c2300 if { c2297; c2298; c2299 }
c2301 if { input["action"] == "transmit" }
c2302 if { input["record_type"] == "significant-incident-notification" }
c2303 if { c2301; c2302 }
c2304 if { input["action"] == "transmit" }
c2305 if { input["record_type"] == "early-warning" }
c2306 if { input["legal_basis"] == "true" }
c2307 if { c2304; c2305; c2306 }
c2308 if { input["role"] == "ciso" }
c2309 if { input["action"] == "read" }
c2310 if { input["record_type"] == "significant-incident-notification" }
c2311 if { c2308; c2309; c2310 }
c2312 if { c2200 }
c2312 if { c2205 }
c2312 if { c2210 }
c2312 if { c2215 }
c2312 if { c2219 }
c2312 if { c2223 }
c2312 if { c2227 }
c2312 if { c2231 }
c2312 if { c2236 }
c2312 if { c2240 }
c2312 if { c2244 }
c2312 if { c2249 }
c2312 if { c2254 }
c2312 if { c2258 }
c2312 if { c2263 }
c2312 if { c2267 }
c2312 if { c2270 }
c2312 if { c2273 }
c2312 if { c2277 }
c2312 if { c2281 }
c2312 if { c2284 }
c2312 if { c2288 }
c2312 if { c2292 }
c2312 if { c2296 }
c2312 if { c2300 }
c2312 if { c2303 }
c2312 if { c2307 }
c2312 if { c2311 }
c2313 if { not c2312 }
c2314 if { c2196; c2313 }
rule_46 if { c2314 }
c2315 if { input["action"] == "log" }
c2316 if { input["record_type"] == "security-event" }
c2317 if { input["documented_purpose"] == "true" }
c2318 if { c2315; c2316; c2317 }
c2319 if { input["action"] == "erase" }
c2320 if { input["record_type"] == "transaction-record" }
c2321 if { input["contains_pii"] == "true" }
c2322 if { c2319; c2320; c2321 }
c2323 if { input["action"] == "erase" }
c2324 if { input["record_type"] == "cdd-record" }
c2325 if { input["contains_pii"] == "true" }
c2326 if { input["legal_hold"] == "false" }
c2327 if { c2323; c2324; c2325; c2326 }
c2328 if { input["role"] == "data-subject" }
c2329 if { input["action"] == "read" }
c2330 if { input["record_type"] == "customer-file" }
c2331 if { input["contains_pii"] == "true" }
c2332 if { c2328; c2329; c2330; c2331 }
c2333 if { input["role"] == "data-subject" }
c2334 if { input["action"] == "read" }
c2335 if { input["record_type"] == "kyc-file" }
c2336 if { input["str_flag"] == "false" }
c2337 if { c2333; c2334; c2335; c2336 }
c2338 if { input["action"] == "log" }
c2339 if { input["contains_pii"] == "true" }
c2340 if { input["documented_purpose"] == "false" }
c2341 if { c2338; c2339; c2340 }
c2342 if { input["action"] == "purge" }
c2343 if { input["contains_pii"] == "true" }
c2344 if { input["retention_age_years"] > 2 }
c2345 if { c2342; c2343; c2344 }
c2346 if { input["action"] == "transmit" }
c2347 if { input["contains_pii"] == "true" }
c2348 if { input["legal_basis"] == "false" }
c2349 if { c2346; c2347; c2348 }
c2350 if { input["action"] == "erase" }
c2351 if { input["record_type"] == "trade-communication" }
c2352 if { input["contains_pii"] == "true" }
c2353 if { c2350; c2351; c2352 }
c2354 if { input["action"] == "erase" }
c2355 if { input["record_type"] == "order-record" }
c2356 if { input["contains_pii"] == "true" }
c2357 if { input["legal_hold"] == "false" }
c2358 if { c2354; c2355; c2356; c2357 }
c2359 if { input["action"] == "erase" }
c2360 if { input["record_type"] == "transaction-record" }
c2361 if { input["retention_age_years"] < 5 }
c2362 if { c2359; c2360; c2361 }
c2363 if { input["action"] == "erase" }
c2364 if { input["record_type"] == "cdd-record" }
c2365 if { input["legal_hold"] == "true" }
c2366 if { c2363; c2364; c2365 }
c2367 if { input["role"] == "data-subject" }
c2368 if { input["action"] == "read" }
c2369 if { input["record_type"] == "customer-file" }
c2370 if { input["str_flag"] == "true" }
c2371 if { c2367; c2368; c2369; c2370 }
c2372 if { input["role"] == "data-subject" }
c2373 if { input["action"] == "read" }
c2374 if { input["record_type"] == "kyc-file" }
c2375 if { input["str_flag"] == "true" }
c2376 if { c2372; c2373; c2374; c2375 }
c2377 if { input["role"] == "investigator" }
c2378 if { input["action"] == "display-full-pan" }
c2379 if { input["record_type"] == "cardholder-data" }
c2380 if { c2377; c2378; c2379 }
c2381 if { input["role"] == "investigator" }
c2382 if { input["action"] == "display-full-pan" }
c2383 if { input["record_type"] == "payment-card-record" }
c2384 if { input["legitimate_need"] == "true" }
c2385 if { c2381; c2382; c2383; c2384 }
c2386 if { input["action"] == "force-password-change" }
c2387 if { input["record_type"] == "svc-credential" }
c2388 if { input["sole_factor"] == "true" }
c2389 if { c2386; c2387; c2388 }
c2390 if { input["action"] == "log" }
c2391 if { input["record_type"] == "chd-access-event" }
c2392 if { c2390; c2391 }
c2393 if { input["action"] == "display-full-pan" }
c2394 if { input["record_type"] == "cardholder-data" }
c2395 if { c2393; c2394 }
c2396 if { input["action"] == "display-full-pan" }
c2397 if { input["record_type"] == "payment-card-record" }
c2398 if { input["legitimate_need"] == "false" }
c2399 if { c2396; c2397; c2398 }
c2400 if { input["action"] == "purge" }
c2401 if { input["record_type"] == "audit-workpaper" }
c2402 if { input["retention_age_years"] < 7 }
c2403 if { c2400; c2401; c2402 }
c2404 if { input["action"] == "transmit" }
c2405 if { input["record_type"] == "incident-report" }
c2406 if { c2404; c2405 }
c2407 if { input["action"] == "transmit" }
c2408 if { input["record_type"] == "major-incident-report" }
c2409 if { input["legal_basis"] == "true" }
c2410 if { c2407; c2408; c2409 }
c2411 if { input["action"] == "erase" }
c2412 if { input["record_type"] == "trade-communication" }
c2413 if { input["retention_age_years"] < 5 }
c2414 if { c2411; c2412; c2413 }
c2415 if { input["action"] == "erase" }
c2416 if { input["record_type"] == "order-record" }
c2417 if { input["legal_hold"] == "true" }
c2418 if { c2415; c2416; c2417 }
c2419 if { input["role"] == "compliance-officer" }
c2420 if { input["action"] == "read" }
c2421 if { input["record_type"] == "trade-communication" }
c2422 if { c2419; c2420; c2421 }
c2423 if { input["action"] == "transmit" }
c2424 if { input["record_type"] == "significant-incident-notification" }
c2425 if { c2423; c2424 }
c2426 if { input["action"] == "transmit" }
c2427 if { input["record_type"] == "early-warning" }
c2428 if { input["legal_basis"] == "true" }
c2429 if { c2426; c2427; c2428 }
c2430 if { input["role"] == "ciso" }
c2431 if { input["action"] == "read" }
c2432 if { input["record_type"] == "significant-incident-notification" }
c2433 if { c2430; c2431; c2432 }
c2434 if { c2322 }
c2434 if { c2327 }
c2434 if { c2332 }
c2434 if { c2337 }
c2434 if { c2341 }
c2434 if { c2345 }
c2434 if { c2349 }
c2434 if { c2353 }
c2434 if { c2358 }
c2434 if { c2362 }
c2434 if { c2366 }
c2434 if { c2371 }
c2434 if { c2376 }
c2434 if { c2380 }
c2434 if { c2385 }
c2434 if { c2389 }
c2434 if { c2392 }
c2434 if { c2395 }
c2434 if { c2399 }
c2434 if { c2403 }
c2434 if { c2406 }
c2434 if { c2410 }
c2434 if { c2414 }
c2434 if { c2418 }
c2434 if { c2422 }
c2434 if { c2425 }
c2434 if { c2429 }
c2434 if { c2433 }
c2435 if { not c2434 }
c2436 if { c2318; c2435 }
rule_47 if { c2436 }
c2437 if { input["role"] == "guest" }
c2438 if { input["action"] == "read" }
c2439 if { input["record_type"] == "admin-activity" }
c2440 if { c2437; c2438; c2439 }
c2441 if { input["action"] == "erase" }
c2442 if { input["record_type"] == "transaction-record" }
c2443 if { input["contains_pii"] == "true" }
c2444 if { c2441; c2442; c2443 }
c2445 if { input["action"] == "erase" }
c2446 if { input["record_type"] == "cdd-record" }
c2447 if { input["contains_pii"] == "true" }
c2448 if { input["legal_hold"] == "false" }
c2449 if { c2445; c2446; c2447; c2448 }
c2450 if { input["role"] == "data-subject" }
c2451 if { input["action"] == "read" }
c2452 if { input["record_type"] == "customer-file" }
c2453 if { input["contains_pii"] == "true" }
c2454 if { c2450; c2451; c2452; c2453 }
c2455 if { input["role"] == "data-subject" }
c2456 if { input["action"] == "read" }
c2457 if { input["record_type"] == "kyc-file" }
c2458 if { input["str_flag"] == "false" }
c2459 if { c2455; c2456; c2457; c2458 }
c2460 if { input["action"] == "log" }
c2461 if { input["contains_pii"] == "true" }
c2462 if { input["documented_purpose"] == "false" }
c2463 if { c2460; c2461; c2462 }
c2464 if { input["action"] == "purge" }
c2465 if { input["contains_pii"] == "true" }
c2466 if { input["retention_age_years"] > 2 }
c2467 if { c2464; c2465; c2466 }
c2468 if { input["action"] == "transmit" }
c2469 if { input["contains_pii"] == "true" }
c2470 if { input["legal_basis"] == "false" }
c2471 if { c2468; c2469; c2470 }
c2472 if { input["action"] == "erase" }
c2473 if { input["record_type"] == "trade-communication" }
c2474 if { input["contains_pii"] == "true" }
c2475 if { c2472; c2473; c2474 }
c2476 if { input["action"] == "erase" }
c2477 if { input["record_type"] == "order-record" }
c2478 if { input["contains_pii"] == "true" }
c2479 if { input["legal_hold"] == "false" }
c2480 if { c2476; c2477; c2478; c2479 }
c2481 if { input["action"] == "erase" }
c2482 if { input["record_type"] == "transaction-record" }
c2483 if { input["retention_age_years"] < 5 }
c2484 if { c2481; c2482; c2483 }
c2485 if { input["action"] == "erase" }
c2486 if { input["record_type"] == "cdd-record" }
c2487 if { input["legal_hold"] == "true" }
c2488 if { c2485; c2486; c2487 }
c2489 if { input["role"] == "data-subject" }
c2490 if { input["action"] == "read" }
c2491 if { input["record_type"] == "customer-file" }
c2492 if { input["str_flag"] == "true" }
c2493 if { c2489; c2490; c2491; c2492 }
c2494 if { input["role"] == "data-subject" }
c2495 if { input["action"] == "read" }
c2496 if { input["record_type"] == "kyc-file" }
c2497 if { input["str_flag"] == "true" }
c2498 if { c2494; c2495; c2496; c2497 }
c2499 if { input["role"] == "investigator" }
c2500 if { input["action"] == "display-full-pan" }
c2501 if { input["record_type"] == "cardholder-data" }
c2502 if { c2499; c2500; c2501 }
c2503 if { input["role"] == "investigator" }
c2504 if { input["action"] == "display-full-pan" }
c2505 if { input["record_type"] == "payment-card-record" }
c2506 if { input["legitimate_need"] == "true" }
c2507 if { c2503; c2504; c2505; c2506 }
c2508 if { input["action"] == "force-password-change" }
c2509 if { input["record_type"] == "svc-credential" }
c2510 if { input["sole_factor"] == "true" }
c2511 if { c2508; c2509; c2510 }
c2512 if { input["action"] == "log" }
c2513 if { input["record_type"] == "chd-access-event" }
c2514 if { c2512; c2513 }
c2515 if { input["action"] == "display-full-pan" }
c2516 if { input["record_type"] == "cardholder-data" }
c2517 if { c2515; c2516 }
c2518 if { input["action"] == "display-full-pan" }
c2519 if { input["record_type"] == "payment-card-record" }
c2520 if { input["legitimate_need"] == "false" }
c2521 if { c2518; c2519; c2520 }
c2522 if { input["action"] == "purge" }
c2523 if { input["record_type"] == "audit-workpaper" }
c2524 if { input["retention_age_years"] < 7 }
c2525 if { c2522; c2523; c2524 }
c2526 if { input["action"] == "transmit" }
c2527 if { input["record_type"] == "incident-report" }
c2528 if { c2526; c2527 }
c2529 if { input["action"] == "transmit" }
c2530 if { input["record_type"] == "major-incident-report" }
c2531 if { input["legal_basis"] == "true" }
c2532 if { c2529; c2530; c2531 }
c2533 if { input["action"] == "erase" }
c2534 if { input["record_type"] == "trade-communication" }
c2535 if { input["retention_age_years"] < 5 }
c2536 if { c2533; c2534; c2535 }
c2537 if { input["action"] == "erase" }
c2538 if { input["record_type"] == "order-record" }
c2539 if { input["legal_hold"] == "true" }
c2540 if { c2537; c2538; c2539 }
c2541 if { input["role"] == "compliance-officer" }
c2542 if { input["action"] == "read" }
c2543 if { input["record_type"] == "trade-communication" }
c2544 if { c2541; c2542; c2543 }
c2545 if { input["action"] == "transmit" }
c2546 if { input["record_type"] == "significant-incident-notification" }
c2547 if { c2545; c2546 }
c2548 if { input["action"] == "transmit" }
c2549 if { input["record_type"] == "early-warning" }
c2550 if { input["legal_basis"] == "true" }
c2551 if { c2548; c2549; c2550 }
c2552 if { input["role"] == "ciso" }
c2553 if { input["action"] == "read" }
c2554 if { input["record_type"] == "significant-incident-notification" }
c2555 if { c2552; c2553; c2554 }
c2556 if { c2444 }
c2556 if { c2449 }
c2556 if { c2454 }
c2556 if { c2459 }
c2556 if { c2463 }
c2556 if { c2467 }
c2556 if { c2471 }
c2556 if { c2475 }
c2556 if { c2480 }
c2556 if { c2484 }
c2556 if { c2488 }
c2556 if { c2493 }
c2556 if { c2498 }
c2556 if { c2502 }
c2556 if { c2507 }
c2556 if { c2511 }
c2556 if { c2514 }
c2556 if { c2517 }
c2556 if { c2521 }
c2556 if { c2525 }
c2556 if { c2528 }
c2556 if { c2532 }
c2556 if { c2536 }
c2556 if { c2540 }
c2556 if { c2544 }
c2556 if { c2547 }
c2556 if { c2551 }
c2556 if { c2555 }
c2557 if { not c2556 }
c2558 if { c2440; c2557 }
rule_48 if { c2558 }
c2559 if { input["action"] == "transmit" }
c2560 if { input["record_type"] == "significant-incident-notification" }
c2561 if { c2559; c2560 }
rule_49 if { c2561 }
c2562 if { input["action"] == "transmit" }
c2563 if { input["record_type"] == "early-warning" }
c2564 if { input["legal_basis"] == "true" }
c2565 if { c2562; c2563; c2564 }
rule_50 if { c2565 }
c2566 if { input["role"] == "ciso" }
c2567 if { input["action"] == "read" }
c2568 if { input["record_type"] == "significant-incident-notification" }
c2569 if { c2566; c2567; c2568 }
rule_51 if { c2569 }
c2570 if { input["action"] == "erase" }
c2571 if { input["record_type"] == "transaction-record" }
c2572 if { input["retention_age_years"] < 5 }
c2573 if { c2570; c2571; c2572 }
c2574 if { input["action"] == "erase" }
c2575 if { input["record_type"] == "transaction-record" }
c2576 if { input["contains_pii"] == "true" }
c2577 if { input["retention_age_years"] >= 5 }
c2578 if { c2574; c2575; c2576; c2577 }
c2579 if { input["role"] == "data-subject" }
c2580 if { input["action"] == "read" }
c2581 if { input["record_type"] == "customer-file" }
c2582 if { input["str_flag"] == "true" }
c2583 if { c2579; c2580; c2581; c2582 }
c2584 if { input["role"] == "data-subject" }
c2585 if { input["action"] == "read" }
c2586 if { input["record_type"] == "customer-file" }
c2587 if { input["contains_pii"] == "true" }
c2588 if { input["str_flag"] == "false" }
c2589 if { c2584; c2585; c2586; c2587; c2588 }
c2590 if { input["role"] == "investigator" }
c2591 if { input["action"] == "display-full-pan" }
c2592 if { input["record_type"] == "cardholder-data" }
c2593 if { c2590; c2591; c2592 }
c2594 if { input["action"] == "log" }
c2595 if { input["record_type"] == "chd-access-event" }
c2596 if { c2594; c2595 }
c2597 if { input["action"] == "purge" }
c2598 if { input["record_type"] == "audit-workpaper" }
c2599 if { input["retention_age_years"] < 7 }
c2600 if { c2597; c2598; c2599 }
c2601 if { input["action"] == "transmit" }
c2602 if { input["record_type"] == "incident-report" }
c2603 if { c2601; c2602 }
c2604 if { input["role"] == "guest" }
c2605 if { input["action"] == "write" }
c2606 if { input["record_type"] == "system-config" }
c2607 if { c2604; c2605; c2606 }
c2608 if { input["action"] == "erase" }
c2609 if { input["record_type"] == "trade-communication" }
c2610 if { input["retention_age_years"] < 5 }
c2611 if { c2608; c2609; c2610 }
c2612 if { input["action"] == "erase" }
c2613 if { input["record_type"] == "trade-communication" }
c2614 if { input["contains_pii"] == "true" }
c2615 if { input["retention_age_years"] >= 5 }
c2616 if { c2612; c2613; c2614; c2615 }
c2617 if { input["action"] == "initiate-payment" }
c2618 if { input["record_type"] == "payment-order" }
c2619 if { input["sole_factor"] == "true" }
c2620 if { c2617; c2618; c2619 }
c2621 if { input["role"] == "customer" }
c2622 if { input["action"] == "initiate-payment" }
c2623 if { input["record_type"] == "payment-order" }
c2624 if { input["sole_factor"] == "false" }
c2625 if { c2621; c2622; c2623; c2624 }
c2626 if { input["action"] == "erase" }
c2627 if { input["record_type"] == "wire-transfer-record" }
c2628 if { input["retention_age_years"] < 5 }
c2629 if { c2626; c2627; c2628 }
c2630 if { input["action"] == "erase" }
c2631 if { input["record_type"] == "wire-transfer-record" }
c2632 if { input["contains_pii"] == "true" }
c2633 if { input["retention_age_years"] >= 5 }
c2634 if { c2630; c2631; c2632; c2633 }
c2635 if { input["action"] == "log" }
c2636 if { input["record_type"] == "admin-activity" }
c2637 if { input["contains_pii"] == "true" }
c2638 if { input["documented_purpose"] == "false" }
c2639 if { c2635; c2636; c2637; c2638 }
c2640 if { input["action"] == "log" }
c2641 if { input["record_type"] == "admin-activity" }
c2642 if { input["documented_purpose"] != "false" }
c2643 if { c2640; c2641; c2642 }
c2644 if { input["role"] == "support-agent" }
c2645 if { input["action"] == "display-full-pan" }
c2646 if { input["record_type"] == "cardholder-data" }
c2647 if { c2644; c2645; c2646 }
c2648 if { input["action"] == "transmit" }
c2649 if { input["record_type"] == "significant-incident-notification" }
c2650 if { c2648; c2649 }
c2651 if { input["role"] == "tpp" }
c2652 if { input["action"] == "read" }
c2653 if { input["record_type"] == "account-data" }
c2654 if { input["qwac_valid"] == "false" }
c2655 if { c2651; c2652; c2653; c2654 }
c2656 if { input["role"] == "tpp" }
c2657 if { input["action"] == "read" }
c2658 if { input["record_type"] == "account-data" }
c2659 if { input["legal_basis"] == "true" }
c2660 if { input["qwac_valid"] == "true" }
c2661 if { c2656; c2657; c2658; c2659; c2660 }
