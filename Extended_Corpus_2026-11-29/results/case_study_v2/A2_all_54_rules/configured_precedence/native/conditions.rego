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
c33 if { input["record_type"] == "credential" }
c34 if { input["password_age_days"] > 90 }
c35 if { c32; c33; c34 }
c36 if { input["action"] == "force-password-change" }
c37 if { input["record_type"] == "svc-credential" }
c38 if { input["sole_factor"] == "true" }
c39 if { c36; c37; c38 }
c40 if { input["action"] == "log" }
c41 if { input["record_type"] == "chd-access-event" }
c42 if { c40; c41 }
c43 if { input["action"] == "display-full-pan" }
c44 if { input["record_type"] == "cardholder-data" }
c45 if { c43; c44 }
c46 if { input["action"] == "display-full-pan" }
c47 if { input["record_type"] == "payment-card-record" }
c48 if { input["legitimate_need"] == "false" }
c49 if { c46; c47; c48 }
c50 if { input["action"] == "purge" }
c51 if { input["record_type"] == "audit-workpaper" }
c52 if { input["retention_age_years"] < 7 }
c53 if { c50; c51; c52 }
c54 if { input["action"] == "transmit" }
c55 if { input["record_type"] == "incident-report" }
c56 if { c54; c55 }
c57 if { input["action"] == "transmit" }
c58 if { input["record_type"] == "major-incident-report" }
c59 if { input["legal_basis"] == "true" }
c60 if { c57; c58; c59 }
c61 if { input["action"] == "erase" }
c62 if { input["record_type"] == "trade-communication" }
c63 if { input["retention_age_years"] < 5 }
c64 if { c61; c62; c63 }
c65 if { input["action"] == "erase" }
c66 if { input["record_type"] == "order-record" }
c67 if { input["legal_hold"] == "true" }
c68 if { c65; c66; c67 }
c69 if { input["role"] == "compliance-officer" }
c70 if { input["action"] == "read" }
c71 if { input["record_type"] == "trade-communication" }
c72 if { c69; c70; c71 }
c73 if { input["action"] == "transmit" }
c74 if { input["record_type"] == "significant-incident-notification" }
c75 if { c73; c74 }
c76 if { input["action"] == "transmit" }
c77 if { input["record_type"] == "early-warning" }
c78 if { input["legal_basis"] == "true" }
c79 if { c76; c77; c78 }
c80 if { input["role"] == "ciso" }
c81 if { input["action"] == "read" }
c82 if { input["record_type"] == "significant-incident-notification" }
c83 if { c80; c81; c82 }
c84 if { c8 }
c84 if { c12 }
c84 if { c17 }
c84 if { c22 }
c84 if { c26 }
c84 if { c31 }
c84 if { c35 }
c84 if { c39 }
c84 if { c42 }
c84 if { c45 }
c84 if { c49 }
c84 if { c53 }
c84 if { c56 }
c84 if { c60 }
c84 if { c64 }
c84 if { c68 }
c84 if { c72 }
c84 if { c75 }
c84 if { c79 }
c84 if { c83 }
c85 if { not c84 }
c86 if { c4; c85 }
rule_0 if { c86 }
c87 if { input["action"] == "erase" }
c88 if { input["record_type"] == "cdd-record" }
c89 if { input["contains_pii"] == "true" }
c90 if { input["legal_hold"] == "false" }
c91 if { c87; c88; c89; c90 }
c92 if { input["action"] == "erase" }
c93 if { input["record_type"] == "transaction-record" }
c94 if { input["retention_age_years"] < 5 }
c95 if { c92; c93; c94 }
c96 if { input["action"] == "erase" }
c97 if { input["record_type"] == "cdd-record" }
c98 if { input["legal_hold"] == "true" }
c99 if { c96; c97; c98 }
c100 if { input["role"] == "data-subject" }
c101 if { input["action"] == "read" }
c102 if { input["record_type"] == "customer-file" }
c103 if { input["str_flag"] == "true" }
c104 if { c100; c101; c102; c103 }
c105 if { input["role"] == "data-subject" }
c106 if { input["action"] == "read" }
c107 if { input["record_type"] == "kyc-file" }
c108 if { input["str_flag"] == "true" }
c109 if { c105; c106; c107; c108 }
c110 if { input["role"] == "investigator" }
c111 if { input["action"] == "display-full-pan" }
c112 if { input["record_type"] == "cardholder-data" }
c113 if { c110; c111; c112 }
c114 if { input["role"] == "investigator" }
c115 if { input["action"] == "display-full-pan" }
c116 if { input["record_type"] == "payment-card-record" }
c117 if { input["legitimate_need"] == "true" }
c118 if { c114; c115; c116; c117 }
c119 if { input["action"] == "force-password-change" }
c120 if { input["record_type"] == "credential" }
c121 if { input["password_age_days"] > 90 }
c122 if { c119; c120; c121 }
c123 if { input["action"] == "force-password-change" }
c124 if { input["record_type"] == "svc-credential" }
c125 if { input["sole_factor"] == "true" }
c126 if { c123; c124; c125 }
c127 if { input["action"] == "log" }
c128 if { input["record_type"] == "chd-access-event" }
c129 if { c127; c128 }
c130 if { input["action"] == "display-full-pan" }
c131 if { input["record_type"] == "cardholder-data" }
c132 if { c130; c131 }
c133 if { input["action"] == "display-full-pan" }
c134 if { input["record_type"] == "payment-card-record" }
c135 if { input["legitimate_need"] == "false" }
c136 if { c133; c134; c135 }
c137 if { input["action"] == "purge" }
c138 if { input["record_type"] == "audit-workpaper" }
c139 if { input["retention_age_years"] < 7 }
c140 if { c137; c138; c139 }
c141 if { input["action"] == "transmit" }
c142 if { input["record_type"] == "incident-report" }
c143 if { c141; c142 }
c144 if { input["action"] == "transmit" }
c145 if { input["record_type"] == "major-incident-report" }
c146 if { input["legal_basis"] == "true" }
c147 if { c144; c145; c146 }
c148 if { input["action"] == "erase" }
c149 if { input["record_type"] == "trade-communication" }
c150 if { input["retention_age_years"] < 5 }
c151 if { c148; c149; c150 }
c152 if { input["action"] == "erase" }
c153 if { input["record_type"] == "order-record" }
c154 if { input["legal_hold"] == "true" }
c155 if { c152; c153; c154 }
c156 if { input["role"] == "compliance-officer" }
c157 if { input["action"] == "read" }
c158 if { input["record_type"] == "trade-communication" }
c159 if { c156; c157; c158 }
c160 if { input["action"] == "transmit" }
c161 if { input["record_type"] == "significant-incident-notification" }
c162 if { c160; c161 }
c163 if { input["action"] == "transmit" }
c164 if { input["record_type"] == "early-warning" }
c165 if { input["legal_basis"] == "true" }
c166 if { c163; c164; c165 }
c167 if { input["role"] == "ciso" }
c168 if { input["action"] == "read" }
c169 if { input["record_type"] == "significant-incident-notification" }
c170 if { c167; c168; c169 }
c171 if { c95 }
c171 if { c99 }
c171 if { c104 }
c171 if { c109 }
c171 if { c113 }
c171 if { c118 }
c171 if { c122 }
c171 if { c126 }
c171 if { c129 }
c171 if { c132 }
c171 if { c136 }
c171 if { c140 }
c171 if { c143 }
c171 if { c147 }
c171 if { c151 }
c171 if { c155 }
c171 if { c159 }
c171 if { c162 }
c171 if { c166 }
c171 if { c170 }
c172 if { not c171 }
c173 if { c91; c172 }
rule_1 if { c173 }
c174 if { input["role"] == "data-subject" }
c175 if { input["action"] == "read" }
c176 if { input["record_type"] == "customer-file" }
c177 if { input["contains_pii"] == "true" }
c178 if { c174; c175; c176; c177 }
c179 if { input["action"] == "erase" }
c180 if { input["record_type"] == "transaction-record" }
c181 if { input["retention_age_years"] < 5 }
c182 if { c179; c180; c181 }
c183 if { input["action"] == "erase" }
c184 if { input["record_type"] == "cdd-record" }
c185 if { input["legal_hold"] == "true" }
c186 if { c183; c184; c185 }
c187 if { input["role"] == "data-subject" }
c188 if { input["action"] == "read" }
c189 if { input["record_type"] == "customer-file" }
c190 if { input["str_flag"] == "true" }
c191 if { c187; c188; c189; c190 }
c192 if { input["role"] == "data-subject" }
c193 if { input["action"] == "read" }
c194 if { input["record_type"] == "kyc-file" }
c195 if { input["str_flag"] == "true" }
c196 if { c192; c193; c194; c195 }
c197 if { input["role"] == "investigator" }
c198 if { input["action"] == "display-full-pan" }
c199 if { input["record_type"] == "cardholder-data" }
c200 if { c197; c198; c199 }
c201 if { input["role"] == "investigator" }
c202 if { input["action"] == "display-full-pan" }
c203 if { input["record_type"] == "payment-card-record" }
c204 if { input["legitimate_need"] == "true" }
c205 if { c201; c202; c203; c204 }
c206 if { input["action"] == "force-password-change" }
c207 if { input["record_type"] == "credential" }
c208 if { input["password_age_days"] > 90 }
c209 if { c206; c207; c208 }
c210 if { input["action"] == "force-password-change" }
c211 if { input["record_type"] == "svc-credential" }
c212 if { input["sole_factor"] == "true" }
c213 if { c210; c211; c212 }
c214 if { input["action"] == "log" }
c215 if { input["record_type"] == "chd-access-event" }
c216 if { c214; c215 }
c217 if { input["action"] == "display-full-pan" }
c218 if { input["record_type"] == "cardholder-data" }
c219 if { c217; c218 }
c220 if { input["action"] == "display-full-pan" }
c221 if { input["record_type"] == "payment-card-record" }
c222 if { input["legitimate_need"] == "false" }
c223 if { c220; c221; c222 }
c224 if { input["action"] == "purge" }
c225 if { input["record_type"] == "audit-workpaper" }
c226 if { input["retention_age_years"] < 7 }
c227 if { c224; c225; c226 }
c228 if { input["action"] == "transmit" }
c229 if { input["record_type"] == "incident-report" }
c230 if { c228; c229 }
c231 if { input["action"] == "transmit" }
c232 if { input["record_type"] == "major-incident-report" }
c233 if { input["legal_basis"] == "true" }
c234 if { c231; c232; c233 }
c235 if { input["action"] == "erase" }
c236 if { input["record_type"] == "trade-communication" }
c237 if { input["retention_age_years"] < 5 }
c238 if { c235; c236; c237 }
c239 if { input["action"] == "erase" }
c240 if { input["record_type"] == "order-record" }
c241 if { input["legal_hold"] == "true" }
c242 if { c239; c240; c241 }
c243 if { input["role"] == "compliance-officer" }
c244 if { input["action"] == "read" }
c245 if { input["record_type"] == "trade-communication" }
c246 if { c243; c244; c245 }
c247 if { input["action"] == "transmit" }
c248 if { input["record_type"] == "significant-incident-notification" }
c249 if { c247; c248 }
c250 if { input["action"] == "transmit" }
c251 if { input["record_type"] == "early-warning" }
c252 if { input["legal_basis"] == "true" }
c253 if { c250; c251; c252 }
c254 if { input["role"] == "ciso" }
c255 if { input["action"] == "read" }
c256 if { input["record_type"] == "significant-incident-notification" }
c257 if { c254; c255; c256 }
c258 if { c182 }
c258 if { c186 }
c258 if { c191 }
c258 if { c196 }
c258 if { c200 }
c258 if { c205 }
c258 if { c209 }
c258 if { c213 }
c258 if { c216 }
c258 if { c219 }
c258 if { c223 }
c258 if { c227 }
c258 if { c230 }
c258 if { c234 }
c258 if { c238 }
c258 if { c242 }
c258 if { c246 }
c258 if { c249 }
c258 if { c253 }
c258 if { c257 }
c259 if { not c258 }
c260 if { c178; c259 }
rule_2 if { c260 }
c261 if { input["role"] == "data-subject" }
c262 if { input["action"] == "read" }
c263 if { input["record_type"] == "kyc-file" }
c264 if { input["str_flag"] == "false" }
c265 if { c261; c262; c263; c264 }
c266 if { input["action"] == "erase" }
c267 if { input["record_type"] == "transaction-record" }
c268 if { input["retention_age_years"] < 5 }
c269 if { c266; c267; c268 }
c270 if { input["action"] == "erase" }
c271 if { input["record_type"] == "cdd-record" }
c272 if { input["legal_hold"] == "true" }
c273 if { c270; c271; c272 }
c274 if { input["role"] == "data-subject" }
c275 if { input["action"] == "read" }
c276 if { input["record_type"] == "customer-file" }
c277 if { input["str_flag"] == "true" }
c278 if { c274; c275; c276; c277 }
c279 if { input["role"] == "data-subject" }
c280 if { input["action"] == "read" }
c281 if { input["record_type"] == "kyc-file" }
c282 if { input["str_flag"] == "true" }
c283 if { c279; c280; c281; c282 }
c284 if { input["role"] == "investigator" }
c285 if { input["action"] == "display-full-pan" }
c286 if { input["record_type"] == "cardholder-data" }
c287 if { c284; c285; c286 }
c288 if { input["role"] == "investigator" }
c289 if { input["action"] == "display-full-pan" }
c290 if { input["record_type"] == "payment-card-record" }
c291 if { input["legitimate_need"] == "true" }
c292 if { c288; c289; c290; c291 }
c293 if { input["action"] == "force-password-change" }
c294 if { input["record_type"] == "credential" }
c295 if { input["password_age_days"] > 90 }
c296 if { c293; c294; c295 }
c297 if { input["action"] == "force-password-change" }
c298 if { input["record_type"] == "svc-credential" }
c299 if { input["sole_factor"] == "true" }
c300 if { c297; c298; c299 }
c301 if { input["action"] == "log" }
c302 if { input["record_type"] == "chd-access-event" }
c303 if { c301; c302 }
c304 if { input["action"] == "display-full-pan" }
c305 if { input["record_type"] == "cardholder-data" }
c306 if { c304; c305 }
c307 if { input["action"] == "display-full-pan" }
c308 if { input["record_type"] == "payment-card-record" }
c309 if { input["legitimate_need"] == "false" }
c310 if { c307; c308; c309 }
c311 if { input["action"] == "purge" }
c312 if { input["record_type"] == "audit-workpaper" }
c313 if { input["retention_age_years"] < 7 }
c314 if { c311; c312; c313 }
c315 if { input["action"] == "transmit" }
c316 if { input["record_type"] == "incident-report" }
c317 if { c315; c316 }
c318 if { input["action"] == "transmit" }
c319 if { input["record_type"] == "major-incident-report" }
c320 if { input["legal_basis"] == "true" }
c321 if { c318; c319; c320 }
c322 if { input["action"] == "erase" }
c323 if { input["record_type"] == "trade-communication" }
c324 if { input["retention_age_years"] < 5 }
c325 if { c322; c323; c324 }
c326 if { input["action"] == "erase" }
c327 if { input["record_type"] == "order-record" }
c328 if { input["legal_hold"] == "true" }
c329 if { c326; c327; c328 }
c330 if { input["role"] == "compliance-officer" }
c331 if { input["action"] == "read" }
c332 if { input["record_type"] == "trade-communication" }
c333 if { c330; c331; c332 }
c334 if { input["action"] == "transmit" }
c335 if { input["record_type"] == "significant-incident-notification" }
c336 if { c334; c335 }
c337 if { input["action"] == "transmit" }
c338 if { input["record_type"] == "early-warning" }
c339 if { input["legal_basis"] == "true" }
c340 if { c337; c338; c339 }
c341 if { input["role"] == "ciso" }
c342 if { input["action"] == "read" }
c343 if { input["record_type"] == "significant-incident-notification" }
c344 if { c341; c342; c343 }
c345 if { c269 }
c345 if { c273 }
c345 if { c278 }
c345 if { c283 }
c345 if { c287 }
c345 if { c292 }
c345 if { c296 }
c345 if { c300 }
c345 if { c303 }
c345 if { c306 }
c345 if { c310 }
c345 if { c314 }
c345 if { c317 }
c345 if { c321 }
c345 if { c325 }
c345 if { c329 }
c345 if { c333 }
c345 if { c336 }
c345 if { c340 }
c345 if { c344 }
c346 if { not c345 }
c347 if { c265; c346 }
rule_3 if { c347 }
c348 if { input["action"] == "log" }
c349 if { input["contains_pii"] == "true" }
c350 if { input["documented_purpose"] == "false" }
c351 if { c348; c349; c350 }
c352 if { input["action"] == "erase" }
c353 if { input["record_type"] == "transaction-record" }
c354 if { input["retention_age_years"] < 5 }
c355 if { c352; c353; c354 }
c356 if { input["action"] == "erase" }
c357 if { input["record_type"] == "cdd-record" }
c358 if { input["legal_hold"] == "true" }
c359 if { c356; c357; c358 }
c360 if { input["role"] == "data-subject" }
c361 if { input["action"] == "read" }
c362 if { input["record_type"] == "customer-file" }
c363 if { input["str_flag"] == "true" }
c364 if { c360; c361; c362; c363 }
c365 if { input["role"] == "data-subject" }
c366 if { input["action"] == "read" }
c367 if { input["record_type"] == "kyc-file" }
c368 if { input["str_flag"] == "true" }
c369 if { c365; c366; c367; c368 }
c370 if { input["role"] == "investigator" }
c371 if { input["action"] == "display-full-pan" }
c372 if { input["record_type"] == "cardholder-data" }
c373 if { c370; c371; c372 }
c374 if { input["role"] == "investigator" }
c375 if { input["action"] == "display-full-pan" }
c376 if { input["record_type"] == "payment-card-record" }
c377 if { input["legitimate_need"] == "true" }
c378 if { c374; c375; c376; c377 }
c379 if { input["action"] == "force-password-change" }
c380 if { input["record_type"] == "credential" }
c381 if { input["password_age_days"] > 90 }
c382 if { c379; c380; c381 }
c383 if { input["action"] == "force-password-change" }
c384 if { input["record_type"] == "svc-credential" }
c385 if { input["sole_factor"] == "true" }
c386 if { c383; c384; c385 }
c387 if { input["action"] == "log" }
c388 if { input["record_type"] == "chd-access-event" }
c389 if { c387; c388 }
c390 if { input["action"] == "display-full-pan" }
c391 if { input["record_type"] == "cardholder-data" }
c392 if { c390; c391 }
c393 if { input["action"] == "display-full-pan" }
c394 if { input["record_type"] == "payment-card-record" }
c395 if { input["legitimate_need"] == "false" }
c396 if { c393; c394; c395 }
c397 if { input["action"] == "purge" }
c398 if { input["record_type"] == "audit-workpaper" }
c399 if { input["retention_age_years"] < 7 }
c400 if { c397; c398; c399 }
c401 if { input["action"] == "transmit" }
c402 if { input["record_type"] == "incident-report" }
c403 if { c401; c402 }
c404 if { input["action"] == "transmit" }
c405 if { input["record_type"] == "major-incident-report" }
c406 if { input["legal_basis"] == "true" }
c407 if { c404; c405; c406 }
c408 if { input["action"] == "erase" }
c409 if { input["record_type"] == "trade-communication" }
c410 if { input["retention_age_years"] < 5 }
c411 if { c408; c409; c410 }
c412 if { input["action"] == "erase" }
c413 if { input["record_type"] == "order-record" }
c414 if { input["legal_hold"] == "true" }
c415 if { c412; c413; c414 }
c416 if { input["role"] == "compliance-officer" }
c417 if { input["action"] == "read" }
c418 if { input["record_type"] == "trade-communication" }
c419 if { c416; c417; c418 }
c420 if { input["action"] == "transmit" }
c421 if { input["record_type"] == "significant-incident-notification" }
c422 if { c420; c421 }
c423 if { input["action"] == "transmit" }
c424 if { input["record_type"] == "early-warning" }
c425 if { input["legal_basis"] == "true" }
c426 if { c423; c424; c425 }
c427 if { input["role"] == "ciso" }
c428 if { input["action"] == "read" }
c429 if { input["record_type"] == "significant-incident-notification" }
c430 if { c427; c428; c429 }
c431 if { c355 }
c431 if { c359 }
c431 if { c364 }
c431 if { c369 }
c431 if { c373 }
c431 if { c378 }
c431 if { c382 }
c431 if { c386 }
c431 if { c389 }
c431 if { c392 }
c431 if { c396 }
c431 if { c400 }
c431 if { c403 }
c431 if { c407 }
c431 if { c411 }
c431 if { c415 }
c431 if { c419 }
c431 if { c422 }
c431 if { c426 }
c431 if { c430 }
c432 if { not c431 }
c433 if { c351; c432 }
rule_4 if { c433 }
c434 if { input["action"] == "purge" }
c435 if { input["contains_pii"] == "true" }
c436 if { input["retention_age_years"] > 2 }
c437 if { c434; c435; c436 }
c438 if { input["action"] == "erase" }
c439 if { input["record_type"] == "transaction-record" }
c440 if { input["retention_age_years"] < 5 }
c441 if { c438; c439; c440 }
c442 if { input["action"] == "erase" }
c443 if { input["record_type"] == "cdd-record" }
c444 if { input["legal_hold"] == "true" }
c445 if { c442; c443; c444 }
c446 if { input["role"] == "data-subject" }
c447 if { input["action"] == "read" }
c448 if { input["record_type"] == "customer-file" }
c449 if { input["str_flag"] == "true" }
c450 if { c446; c447; c448; c449 }
c451 if { input["role"] == "data-subject" }
c452 if { input["action"] == "read" }
c453 if { input["record_type"] == "kyc-file" }
c454 if { input["str_flag"] == "true" }
c455 if { c451; c452; c453; c454 }
c456 if { input["role"] == "investigator" }
c457 if { input["action"] == "display-full-pan" }
c458 if { input["record_type"] == "cardholder-data" }
c459 if { c456; c457; c458 }
c460 if { input["role"] == "investigator" }
c461 if { input["action"] == "display-full-pan" }
c462 if { input["record_type"] == "payment-card-record" }
c463 if { input["legitimate_need"] == "true" }
c464 if { c460; c461; c462; c463 }
c465 if { input["action"] == "force-password-change" }
c466 if { input["record_type"] == "credential" }
c467 if { input["password_age_days"] > 90 }
c468 if { c465; c466; c467 }
c469 if { input["action"] == "force-password-change" }
c470 if { input["record_type"] == "svc-credential" }
c471 if { input["sole_factor"] == "true" }
c472 if { c469; c470; c471 }
c473 if { input["action"] == "log" }
c474 if { input["record_type"] == "chd-access-event" }
c475 if { c473; c474 }
c476 if { input["action"] == "display-full-pan" }
c477 if { input["record_type"] == "cardholder-data" }
c478 if { c476; c477 }
c479 if { input["action"] == "display-full-pan" }
c480 if { input["record_type"] == "payment-card-record" }
c481 if { input["legitimate_need"] == "false" }
c482 if { c479; c480; c481 }
c483 if { input["action"] == "purge" }
c484 if { input["record_type"] == "audit-workpaper" }
c485 if { input["retention_age_years"] < 7 }
c486 if { c483; c484; c485 }
c487 if { input["action"] == "transmit" }
c488 if { input["record_type"] == "incident-report" }
c489 if { c487; c488 }
c490 if { input["action"] == "transmit" }
c491 if { input["record_type"] == "major-incident-report" }
c492 if { input["legal_basis"] == "true" }
c493 if { c490; c491; c492 }
c494 if { input["action"] == "erase" }
c495 if { input["record_type"] == "trade-communication" }
c496 if { input["retention_age_years"] < 5 }
c497 if { c494; c495; c496 }
c498 if { input["action"] == "erase" }
c499 if { input["record_type"] == "order-record" }
c500 if { input["legal_hold"] == "true" }
c501 if { c498; c499; c500 }
c502 if { input["role"] == "compliance-officer" }
c503 if { input["action"] == "read" }
c504 if { input["record_type"] == "trade-communication" }
c505 if { c502; c503; c504 }
c506 if { input["action"] == "transmit" }
c507 if { input["record_type"] == "significant-incident-notification" }
c508 if { c506; c507 }
c509 if { input["action"] == "transmit" }
c510 if { input["record_type"] == "early-warning" }
c511 if { input["legal_basis"] == "true" }
c512 if { c509; c510; c511 }
c513 if { input["role"] == "ciso" }
c514 if { input["action"] == "read" }
c515 if { input["record_type"] == "significant-incident-notification" }
c516 if { c513; c514; c515 }
c517 if { c441 }
c517 if { c445 }
c517 if { c450 }
c517 if { c455 }
c517 if { c459 }
c517 if { c464 }
c517 if { c468 }
c517 if { c472 }
c517 if { c475 }
c517 if { c478 }
c517 if { c482 }
c517 if { c486 }
c517 if { c489 }
c517 if { c493 }
c517 if { c497 }
c517 if { c501 }
c517 if { c505 }
c517 if { c508 }
c517 if { c512 }
c517 if { c516 }
c518 if { not c517 }
c519 if { c437; c518 }
rule_5 if { c519 }
c520 if { input["action"] == "transmit" }
c521 if { input["contains_pii"] == "true" }
c522 if { input["legal_basis"] == "false" }
c523 if { c520; c521; c522 }
c524 if { input["action"] == "erase" }
c525 if { input["record_type"] == "transaction-record" }
c526 if { input["retention_age_years"] < 5 }
c527 if { c524; c525; c526 }
c528 if { input["action"] == "erase" }
c529 if { input["record_type"] == "cdd-record" }
c530 if { input["legal_hold"] == "true" }
c531 if { c528; c529; c530 }
c532 if { input["role"] == "data-subject" }
c533 if { input["action"] == "read" }
c534 if { input["record_type"] == "customer-file" }
c535 if { input["str_flag"] == "true" }
c536 if { c532; c533; c534; c535 }
c537 if { input["role"] == "data-subject" }
c538 if { input["action"] == "read" }
c539 if { input["record_type"] == "kyc-file" }
c540 if { input["str_flag"] == "true" }
c541 if { c537; c538; c539; c540 }
c542 if { input["role"] == "investigator" }
c543 if { input["action"] == "display-full-pan" }
c544 if { input["record_type"] == "cardholder-data" }
c545 if { c542; c543; c544 }
c546 if { input["role"] == "investigator" }
c547 if { input["action"] == "display-full-pan" }
c548 if { input["record_type"] == "payment-card-record" }
c549 if { input["legitimate_need"] == "true" }
c550 if { c546; c547; c548; c549 }
c551 if { input["action"] == "force-password-change" }
c552 if { input["record_type"] == "credential" }
c553 if { input["password_age_days"] > 90 }
c554 if { c551; c552; c553 }
c555 if { input["action"] == "force-password-change" }
c556 if { input["record_type"] == "svc-credential" }
c557 if { input["sole_factor"] == "true" }
c558 if { c555; c556; c557 }
c559 if { input["action"] == "log" }
c560 if { input["record_type"] == "chd-access-event" }
c561 if { c559; c560 }
c562 if { input["action"] == "display-full-pan" }
c563 if { input["record_type"] == "cardholder-data" }
c564 if { c562; c563 }
c565 if { input["action"] == "display-full-pan" }
c566 if { input["record_type"] == "payment-card-record" }
c567 if { input["legitimate_need"] == "false" }
c568 if { c565; c566; c567 }
c569 if { input["action"] == "purge" }
c570 if { input["record_type"] == "audit-workpaper" }
c571 if { input["retention_age_years"] < 7 }
c572 if { c569; c570; c571 }
c573 if { input["action"] == "transmit" }
c574 if { input["record_type"] == "incident-report" }
c575 if { c573; c574 }
c576 if { input["action"] == "transmit" }
c577 if { input["record_type"] == "major-incident-report" }
c578 if { input["legal_basis"] == "true" }
c579 if { c576; c577; c578 }
c580 if { input["action"] == "erase" }
c581 if { input["record_type"] == "trade-communication" }
c582 if { input["retention_age_years"] < 5 }
c583 if { c580; c581; c582 }
c584 if { input["action"] == "erase" }
c585 if { input["record_type"] == "order-record" }
c586 if { input["legal_hold"] == "true" }
c587 if { c584; c585; c586 }
c588 if { input["role"] == "compliance-officer" }
c589 if { input["action"] == "read" }
c590 if { input["record_type"] == "trade-communication" }
c591 if { c588; c589; c590 }
c592 if { input["action"] == "transmit" }
c593 if { input["record_type"] == "significant-incident-notification" }
c594 if { c592; c593 }
c595 if { input["action"] == "transmit" }
c596 if { input["record_type"] == "early-warning" }
c597 if { input["legal_basis"] == "true" }
c598 if { c595; c596; c597 }
c599 if { input["role"] == "ciso" }
c600 if { input["action"] == "read" }
c601 if { input["record_type"] == "significant-incident-notification" }
c602 if { c599; c600; c601 }
c603 if { c527 }
c603 if { c531 }
c603 if { c536 }
c603 if { c541 }
c603 if { c545 }
c603 if { c550 }
c603 if { c554 }
c603 if { c558 }
c603 if { c561 }
c603 if { c564 }
c603 if { c568 }
c603 if { c572 }
c603 if { c575 }
c603 if { c579 }
c603 if { c583 }
c603 if { c587 }
c603 if { c591 }
c603 if { c594 }
c603 if { c598 }
c603 if { c602 }
c604 if { not c603 }
c605 if { c523; c604 }
rule_6 if { c605 }
c606 if { input["action"] == "erase" }
c607 if { input["record_type"] == "trade-communication" }
c608 if { input["contains_pii"] == "true" }
c609 if { c606; c607; c608 }
c610 if { input["action"] == "erase" }
c611 if { input["record_type"] == "transaction-record" }
c612 if { input["retention_age_years"] < 5 }
c613 if { c610; c611; c612 }
c614 if { input["action"] == "erase" }
c615 if { input["record_type"] == "cdd-record" }
c616 if { input["legal_hold"] == "true" }
c617 if { c614; c615; c616 }
c618 if { input["role"] == "data-subject" }
c619 if { input["action"] == "read" }
c620 if { input["record_type"] == "customer-file" }
c621 if { input["str_flag"] == "true" }
c622 if { c618; c619; c620; c621 }
c623 if { input["role"] == "data-subject" }
c624 if { input["action"] == "read" }
c625 if { input["record_type"] == "kyc-file" }
c626 if { input["str_flag"] == "true" }
c627 if { c623; c624; c625; c626 }
c628 if { input["role"] == "investigator" }
c629 if { input["action"] == "display-full-pan" }
c630 if { input["record_type"] == "cardholder-data" }
c631 if { c628; c629; c630 }
c632 if { input["role"] == "investigator" }
c633 if { input["action"] == "display-full-pan" }
c634 if { input["record_type"] == "payment-card-record" }
c635 if { input["legitimate_need"] == "true" }
c636 if { c632; c633; c634; c635 }
c637 if { input["action"] == "force-password-change" }
c638 if { input["record_type"] == "credential" }
c639 if { input["password_age_days"] > 90 }
c640 if { c637; c638; c639 }
c641 if { input["action"] == "force-password-change" }
c642 if { input["record_type"] == "svc-credential" }
c643 if { input["sole_factor"] == "true" }
c644 if { c641; c642; c643 }
c645 if { input["action"] == "log" }
c646 if { input["record_type"] == "chd-access-event" }
c647 if { c645; c646 }
c648 if { input["action"] == "display-full-pan" }
c649 if { input["record_type"] == "cardholder-data" }
c650 if { c648; c649 }
c651 if { input["action"] == "display-full-pan" }
c652 if { input["record_type"] == "payment-card-record" }
c653 if { input["legitimate_need"] == "false" }
c654 if { c651; c652; c653 }
c655 if { input["action"] == "purge" }
c656 if { input["record_type"] == "audit-workpaper" }
c657 if { input["retention_age_years"] < 7 }
c658 if { c655; c656; c657 }
c659 if { input["action"] == "transmit" }
c660 if { input["record_type"] == "incident-report" }
c661 if { c659; c660 }
c662 if { input["action"] == "transmit" }
c663 if { input["record_type"] == "major-incident-report" }
c664 if { input["legal_basis"] == "true" }
c665 if { c662; c663; c664 }
c666 if { input["action"] == "erase" }
c667 if { input["record_type"] == "trade-communication" }
c668 if { input["retention_age_years"] < 5 }
c669 if { c666; c667; c668 }
c670 if { input["action"] == "erase" }
c671 if { input["record_type"] == "order-record" }
c672 if { input["legal_hold"] == "true" }
c673 if { c670; c671; c672 }
c674 if { input["role"] == "compliance-officer" }
c675 if { input["action"] == "read" }
c676 if { input["record_type"] == "trade-communication" }
c677 if { c674; c675; c676 }
c678 if { input["action"] == "transmit" }
c679 if { input["record_type"] == "significant-incident-notification" }
c680 if { c678; c679 }
c681 if { input["action"] == "transmit" }
c682 if { input["record_type"] == "early-warning" }
c683 if { input["legal_basis"] == "true" }
c684 if { c681; c682; c683 }
c685 if { input["role"] == "ciso" }
c686 if { input["action"] == "read" }
c687 if { input["record_type"] == "significant-incident-notification" }
c688 if { c685; c686; c687 }
c689 if { c613 }
c689 if { c617 }
c689 if { c622 }
c689 if { c627 }
c689 if { c631 }
c689 if { c636 }
c689 if { c640 }
c689 if { c644 }
c689 if { c647 }
c689 if { c650 }
c689 if { c654 }
c689 if { c658 }
c689 if { c661 }
c689 if { c665 }
c689 if { c669 }
c689 if { c673 }
c689 if { c677 }
c689 if { c680 }
c689 if { c684 }
c689 if { c688 }
c690 if { not c689 }
c691 if { c609; c690 }
rule_7 if { c691 }
c692 if { input["action"] == "erase" }
c693 if { input["record_type"] == "order-record" }
c694 if { input["contains_pii"] == "true" }
c695 if { input["legal_hold"] == "false" }
c696 if { c692; c693; c694; c695 }
c697 if { input["action"] == "erase" }
c698 if { input["record_type"] == "transaction-record" }
c699 if { input["retention_age_years"] < 5 }
c700 if { c697; c698; c699 }
c701 if { input["action"] == "erase" }
c702 if { input["record_type"] == "cdd-record" }
c703 if { input["legal_hold"] == "true" }
c704 if { c701; c702; c703 }
c705 if { input["role"] == "data-subject" }
c706 if { input["action"] == "read" }
c707 if { input["record_type"] == "customer-file" }
c708 if { input["str_flag"] == "true" }
c709 if { c705; c706; c707; c708 }
c710 if { input["role"] == "data-subject" }
c711 if { input["action"] == "read" }
c712 if { input["record_type"] == "kyc-file" }
c713 if { input["str_flag"] == "true" }
c714 if { c710; c711; c712; c713 }
c715 if { input["role"] == "investigator" }
c716 if { input["action"] == "display-full-pan" }
c717 if { input["record_type"] == "cardholder-data" }
c718 if { c715; c716; c717 }
c719 if { input["role"] == "investigator" }
c720 if { input["action"] == "display-full-pan" }
c721 if { input["record_type"] == "payment-card-record" }
c722 if { input["legitimate_need"] == "true" }
c723 if { c719; c720; c721; c722 }
c724 if { input["action"] == "force-password-change" }
c725 if { input["record_type"] == "credential" }
c726 if { input["password_age_days"] > 90 }
c727 if { c724; c725; c726 }
c728 if { input["action"] == "force-password-change" }
c729 if { input["record_type"] == "svc-credential" }
c730 if { input["sole_factor"] == "true" }
c731 if { c728; c729; c730 }
c732 if { input["action"] == "log" }
c733 if { input["record_type"] == "chd-access-event" }
c734 if { c732; c733 }
c735 if { input["action"] == "display-full-pan" }
c736 if { input["record_type"] == "cardholder-data" }
c737 if { c735; c736 }
c738 if { input["action"] == "display-full-pan" }
c739 if { input["record_type"] == "payment-card-record" }
c740 if { input["legitimate_need"] == "false" }
c741 if { c738; c739; c740 }
c742 if { input["action"] == "purge" }
c743 if { input["record_type"] == "audit-workpaper" }
c744 if { input["retention_age_years"] < 7 }
c745 if { c742; c743; c744 }
c746 if { input["action"] == "transmit" }
c747 if { input["record_type"] == "incident-report" }
c748 if { c746; c747 }
c749 if { input["action"] == "transmit" }
c750 if { input["record_type"] == "major-incident-report" }
c751 if { input["legal_basis"] == "true" }
c752 if { c749; c750; c751 }
c753 if { input["action"] == "erase" }
c754 if { input["record_type"] == "trade-communication" }
c755 if { input["retention_age_years"] < 5 }
c756 if { c753; c754; c755 }
c757 if { input["action"] == "erase" }
c758 if { input["record_type"] == "order-record" }
c759 if { input["legal_hold"] == "true" }
c760 if { c757; c758; c759 }
c761 if { input["role"] == "compliance-officer" }
c762 if { input["action"] == "read" }
c763 if { input["record_type"] == "trade-communication" }
c764 if { c761; c762; c763 }
c765 if { input["action"] == "transmit" }
c766 if { input["record_type"] == "significant-incident-notification" }
c767 if { c765; c766 }
c768 if { input["action"] == "transmit" }
c769 if { input["record_type"] == "early-warning" }
c770 if { input["legal_basis"] == "true" }
c771 if { c768; c769; c770 }
c772 if { input["role"] == "ciso" }
c773 if { input["action"] == "read" }
c774 if { input["record_type"] == "significant-incident-notification" }
c775 if { c772; c773; c774 }
c776 if { c700 }
c776 if { c704 }
c776 if { c709 }
c776 if { c714 }
c776 if { c718 }
c776 if { c723 }
c776 if { c727 }
c776 if { c731 }
c776 if { c734 }
c776 if { c737 }
c776 if { c741 }
c776 if { c745 }
c776 if { c748 }
c776 if { c752 }
c776 if { c756 }
c776 if { c760 }
c776 if { c764 }
c776 if { c767 }
c776 if { c771 }
c776 if { c775 }
c777 if { not c776 }
c778 if { c696; c777 }
rule_8 if { c778 }
c779 if { input["action"] == "erase" }
c780 if { input["record_type"] == "transaction-record" }
c781 if { input["retention_age_years"] < 5 }
c782 if { c779; c780; c781 }
rule_9 if { c782 }
c783 if { input["action"] == "erase" }
c784 if { input["record_type"] == "cdd-record" }
c785 if { input["legal_hold"] == "true" }
c786 if { c783; c784; c785 }
rule_10 if { c786 }
c787 if { input["role"] == "data-subject" }
c788 if { input["action"] == "read" }
c789 if { input["record_type"] == "customer-file" }
c790 if { input["str_flag"] == "true" }
c791 if { c787; c788; c789; c790 }
rule_11 if { c791 }
c792 if { input["role"] == "data-subject" }
c793 if { input["action"] == "read" }
c794 if { input["record_type"] == "kyc-file" }
c795 if { input["str_flag"] == "true" }
c796 if { c792; c793; c794; c795 }
rule_12 if { c796 }
c797 if { input["role"] == "investigator" }
c798 if { input["action"] == "display-full-pan" }
c799 if { input["record_type"] == "cardholder-data" }
c800 if { c797; c798; c799 }
rule_13 if { c800 }
c801 if { input["role"] == "investigator" }
c802 if { input["action"] == "display-full-pan" }
c803 if { input["record_type"] == "payment-card-record" }
c804 if { input["legitimate_need"] == "true" }
c805 if { c801; c802; c803; c804 }
rule_14 if { c805 }
c806 if { input["action"] == "force-password-change" }
c807 if { input["record_type"] == "credential" }
c808 if { input["password_age_days"] > 90 }
c809 if { c806; c807; c808 }
c810 if { input["action"] == "erase" }
c811 if { input["record_type"] == "transaction-record" }
c812 if { input["retention_age_years"] < 5 }
c813 if { c810; c811; c812 }
c814 if { input["action"] == "erase" }
c815 if { input["record_type"] == "cdd-record" }
c816 if { input["legal_hold"] == "true" }
c817 if { c814; c815; c816 }
c818 if { input["role"] == "data-subject" }
c819 if { input["action"] == "read" }
c820 if { input["record_type"] == "customer-file" }
c821 if { input["str_flag"] == "true" }
c822 if { c818; c819; c820; c821 }
c823 if { input["role"] == "data-subject" }
c824 if { input["action"] == "read" }
c825 if { input["record_type"] == "kyc-file" }
c826 if { input["str_flag"] == "true" }
c827 if { c823; c824; c825; c826 }
c828 if { input["role"] == "investigator" }
c829 if { input["action"] == "display-full-pan" }
c830 if { input["record_type"] == "cardholder-data" }
c831 if { c828; c829; c830 }
c832 if { input["role"] == "investigator" }
c833 if { input["action"] == "display-full-pan" }
c834 if { input["record_type"] == "payment-card-record" }
c835 if { input["legitimate_need"] == "true" }
c836 if { c832; c833; c834; c835 }
c837 if { c813 }
c837 if { c817 }
c837 if { c822 }
c837 if { c827 }
c837 if { c831 }
c837 if { c836 }
c838 if { not c837 }
c839 if { c809; c838 }
rule_15 if { c839 }
c840 if { input["action"] == "force-password-change" }
c841 if { input["record_type"] == "svc-credential" }
c842 if { input["sole_factor"] == "true" }
c843 if { c840; c841; c842 }
c844 if { input["action"] == "erase" }
c845 if { input["record_type"] == "transaction-record" }
c846 if { input["retention_age_years"] < 5 }
c847 if { c844; c845; c846 }
c848 if { input["action"] == "erase" }
c849 if { input["record_type"] == "cdd-record" }
c850 if { input["legal_hold"] == "true" }
c851 if { c848; c849; c850 }
c852 if { input["role"] == "data-subject" }
c853 if { input["action"] == "read" }
c854 if { input["record_type"] == "customer-file" }
c855 if { input["str_flag"] == "true" }
c856 if { c852; c853; c854; c855 }
c857 if { input["role"] == "data-subject" }
c858 if { input["action"] == "read" }
c859 if { input["record_type"] == "kyc-file" }
c860 if { input["str_flag"] == "true" }
c861 if { c857; c858; c859; c860 }
c862 if { input["role"] == "investigator" }
c863 if { input["action"] == "display-full-pan" }
c864 if { input["record_type"] == "cardholder-data" }
c865 if { c862; c863; c864 }
c866 if { input["role"] == "investigator" }
c867 if { input["action"] == "display-full-pan" }
c868 if { input["record_type"] == "payment-card-record" }
c869 if { input["legitimate_need"] == "true" }
c870 if { c866; c867; c868; c869 }
c871 if { c847 }
c871 if { c851 }
c871 if { c856 }
c871 if { c861 }
c871 if { c865 }
c871 if { c870 }
c872 if { not c871 }
c873 if { c843; c872 }
rule_16 if { c873 }
c874 if { input["action"] == "log" }
c875 if { input["record_type"] == "chd-access-event" }
c876 if { c874; c875 }
c877 if { input["action"] == "erase" }
c878 if { input["record_type"] == "transaction-record" }
c879 if { input["retention_age_years"] < 5 }
c880 if { c877; c878; c879 }
c881 if { input["action"] == "erase" }
c882 if { input["record_type"] == "cdd-record" }
c883 if { input["legal_hold"] == "true" }
c884 if { c881; c882; c883 }
c885 if { input["role"] == "data-subject" }
c886 if { input["action"] == "read" }
c887 if { input["record_type"] == "customer-file" }
c888 if { input["str_flag"] == "true" }
c889 if { c885; c886; c887; c888 }
c890 if { input["role"] == "data-subject" }
c891 if { input["action"] == "read" }
c892 if { input["record_type"] == "kyc-file" }
c893 if { input["str_flag"] == "true" }
c894 if { c890; c891; c892; c893 }
c895 if { input["role"] == "investigator" }
c896 if { input["action"] == "display-full-pan" }
c897 if { input["record_type"] == "cardholder-data" }
c898 if { c895; c896; c897 }
c899 if { input["role"] == "investigator" }
c900 if { input["action"] == "display-full-pan" }
c901 if { input["record_type"] == "payment-card-record" }
c902 if { input["legitimate_need"] == "true" }
c903 if { c899; c900; c901; c902 }
c904 if { c880 }
c904 if { c884 }
c904 if { c889 }
c904 if { c894 }
c904 if { c898 }
c904 if { c903 }
c905 if { not c904 }
c906 if { c876; c905 }
rule_17 if { c906 }
c907 if { input["action"] == "display-full-pan" }
c908 if { input["record_type"] == "cardholder-data" }
c909 if { c907; c908 }
c910 if { input["action"] == "erase" }
c911 if { input["record_type"] == "transaction-record" }
c912 if { input["retention_age_years"] < 5 }
c913 if { c910; c911; c912 }
c914 if { input["action"] == "erase" }
c915 if { input["record_type"] == "cdd-record" }
c916 if { input["legal_hold"] == "true" }
c917 if { c914; c915; c916 }
c918 if { input["role"] == "data-subject" }
c919 if { input["action"] == "read" }
c920 if { input["record_type"] == "customer-file" }
c921 if { input["str_flag"] == "true" }
c922 if { c918; c919; c920; c921 }
c923 if { input["role"] == "data-subject" }
c924 if { input["action"] == "read" }
c925 if { input["record_type"] == "kyc-file" }
c926 if { input["str_flag"] == "true" }
c927 if { c923; c924; c925; c926 }
c928 if { input["role"] == "investigator" }
c929 if { input["action"] == "display-full-pan" }
c930 if { input["record_type"] == "cardholder-data" }
c931 if { c928; c929; c930 }
c932 if { input["role"] == "investigator" }
c933 if { input["action"] == "display-full-pan" }
c934 if { input["record_type"] == "payment-card-record" }
c935 if { input["legitimate_need"] == "true" }
c936 if { c932; c933; c934; c935 }
c937 if { c913 }
c937 if { c917 }
c937 if { c922 }
c937 if { c927 }
c937 if { c931 }
c937 if { c936 }
c938 if { not c937 }
c939 if { c909; c938 }
rule_18 if { c939 }
c940 if { input["action"] == "display-full-pan" }
c941 if { input["record_type"] == "payment-card-record" }
c942 if { input["legitimate_need"] == "false" }
c943 if { c940; c941; c942 }
c944 if { input["action"] == "erase" }
c945 if { input["record_type"] == "transaction-record" }
c946 if { input["retention_age_years"] < 5 }
c947 if { c944; c945; c946 }
c948 if { input["action"] == "erase" }
c949 if { input["record_type"] == "cdd-record" }
c950 if { input["legal_hold"] == "true" }
c951 if { c948; c949; c950 }
c952 if { input["role"] == "data-subject" }
c953 if { input["action"] == "read" }
c954 if { input["record_type"] == "customer-file" }
c955 if { input["str_flag"] == "true" }
c956 if { c952; c953; c954; c955 }
c957 if { input["role"] == "data-subject" }
c958 if { input["action"] == "read" }
c959 if { input["record_type"] == "kyc-file" }
c960 if { input["str_flag"] == "true" }
c961 if { c957; c958; c959; c960 }
c962 if { input["role"] == "investigator" }
c963 if { input["action"] == "display-full-pan" }
c964 if { input["record_type"] == "cardholder-data" }
c965 if { c962; c963; c964 }
c966 if { input["role"] == "investigator" }
c967 if { input["action"] == "display-full-pan" }
c968 if { input["record_type"] == "payment-card-record" }
c969 if { input["legitimate_need"] == "true" }
c970 if { c966; c967; c968; c969 }
c971 if { c947 }
c971 if { c951 }
c971 if { c956 }
c971 if { c961 }
c971 if { c965 }
c971 if { c970 }
c972 if { not c971 }
c973 if { c943; c972 }
rule_19 if { c973 }
c974 if { input["action"] == "force-password-change" }
c975 if { input["record_type"] == "credential" }
c976 if { input["compromise_evidence"] == "false" }
c977 if { c974; c975; c976 }
rule_20 if { c977 }
c978 if { input["action"] == "force-password-change" }
c979 if { input["record_type"] == "svc-credential" }
c980 if { input["sole_factor"] == "false" }
c981 if { c978; c979; c980 }
rule_21 if { c981 }
c982 if { input["action"] == "purge" }
c983 if { input["record_type"] == "audit-workpaper" }
c984 if { input["retention_age_years"] < 7 }
c985 if { c982; c983; c984 }
rule_22 if { c985 }
c986 if { input["action"] == "transmit" }
c987 if { input["record_type"] == "incident-report" }
c988 if { c986; c987 }
rule_23 if { c988 }
c989 if { input["action"] == "transmit" }
c990 if { input["record_type"] == "major-incident-report" }
c991 if { input["legal_basis"] == "true" }
c992 if { c989; c990; c991 }
rule_24 if { c992 }
c993 if { input["role"] == "hr-manager" }
c994 if { input["action"] == "read" }
c995 if { input["record_type"] == "leave-request" }
c996 if { c993; c994; c995 }
c997 if { input["action"] == "erase" }
c998 if { input["record_type"] == "transaction-record" }
c999 if { input["contains_pii"] == "true" }
c1000 if { c997; c998; c999 }
c1001 if { input["action"] == "erase" }
c1002 if { input["record_type"] == "cdd-record" }
c1003 if { input["contains_pii"] == "true" }
c1004 if { input["legal_hold"] == "false" }
c1005 if { c1001; c1002; c1003; c1004 }
c1006 if { input["role"] == "data-subject" }
c1007 if { input["action"] == "read" }
c1008 if { input["record_type"] == "customer-file" }
c1009 if { input["contains_pii"] == "true" }
c1010 if { c1006; c1007; c1008; c1009 }
c1011 if { input["role"] == "data-subject" }
c1012 if { input["action"] == "read" }
c1013 if { input["record_type"] == "kyc-file" }
c1014 if { input["str_flag"] == "false" }
c1015 if { c1011; c1012; c1013; c1014 }
c1016 if { input["action"] == "log" }
c1017 if { input["contains_pii"] == "true" }
c1018 if { input["documented_purpose"] == "false" }
c1019 if { c1016; c1017; c1018 }
c1020 if { input["action"] == "purge" }
c1021 if { input["contains_pii"] == "true" }
c1022 if { input["retention_age_years"] > 2 }
c1023 if { c1020; c1021; c1022 }
c1024 if { input["action"] == "transmit" }
c1025 if { input["contains_pii"] == "true" }
c1026 if { input["legal_basis"] == "false" }
c1027 if { c1024; c1025; c1026 }
c1028 if { input["action"] == "erase" }
c1029 if { input["record_type"] == "trade-communication" }
c1030 if { input["contains_pii"] == "true" }
c1031 if { c1028; c1029; c1030 }
c1032 if { input["action"] == "erase" }
c1033 if { input["record_type"] == "order-record" }
c1034 if { input["contains_pii"] == "true" }
c1035 if { input["legal_hold"] == "false" }
c1036 if { c1032; c1033; c1034; c1035 }
c1037 if { input["action"] == "erase" }
c1038 if { input["record_type"] == "transaction-record" }
c1039 if { input["retention_age_years"] < 5 }
c1040 if { c1037; c1038; c1039 }
c1041 if { input["action"] == "erase" }
c1042 if { input["record_type"] == "cdd-record" }
c1043 if { input["legal_hold"] == "true" }
c1044 if { c1041; c1042; c1043 }
c1045 if { input["role"] == "data-subject" }
c1046 if { input["action"] == "read" }
c1047 if { input["record_type"] == "customer-file" }
c1048 if { input["str_flag"] == "true" }
c1049 if { c1045; c1046; c1047; c1048 }
c1050 if { input["role"] == "data-subject" }
c1051 if { input["action"] == "read" }
c1052 if { input["record_type"] == "kyc-file" }
c1053 if { input["str_flag"] == "true" }
c1054 if { c1050; c1051; c1052; c1053 }
c1055 if { input["role"] == "investigator" }
c1056 if { input["action"] == "display-full-pan" }
c1057 if { input["record_type"] == "cardholder-data" }
c1058 if { c1055; c1056; c1057 }
c1059 if { input["role"] == "investigator" }
c1060 if { input["action"] == "display-full-pan" }
c1061 if { input["record_type"] == "payment-card-record" }
c1062 if { input["legitimate_need"] == "true" }
c1063 if { c1059; c1060; c1061; c1062 }
c1064 if { input["action"] == "force-password-change" }
c1065 if { input["record_type"] == "credential" }
c1066 if { input["password_age_days"] > 90 }
c1067 if { c1064; c1065; c1066 }
c1068 if { input["action"] == "force-password-change" }
c1069 if { input["record_type"] == "svc-credential" }
c1070 if { input["sole_factor"] == "true" }
c1071 if { c1068; c1069; c1070 }
c1072 if { input["action"] == "log" }
c1073 if { input["record_type"] == "chd-access-event" }
c1074 if { c1072; c1073 }
c1075 if { input["action"] == "display-full-pan" }
c1076 if { input["record_type"] == "cardholder-data" }
c1077 if { c1075; c1076 }
c1078 if { input["action"] == "display-full-pan" }
c1079 if { input["record_type"] == "payment-card-record" }
c1080 if { input["legitimate_need"] == "false" }
c1081 if { c1078; c1079; c1080 }
c1082 if { input["action"] == "purge" }
c1083 if { input["record_type"] == "audit-workpaper" }
c1084 if { input["retention_age_years"] < 7 }
c1085 if { c1082; c1083; c1084 }
c1086 if { input["action"] == "transmit" }
c1087 if { input["record_type"] == "incident-report" }
c1088 if { c1086; c1087 }
c1089 if { input["action"] == "transmit" }
c1090 if { input["record_type"] == "major-incident-report" }
c1091 if { input["legal_basis"] == "true" }
c1092 if { c1089; c1090; c1091 }
c1093 if { input["action"] == "erase" }
c1094 if { input["record_type"] == "trade-communication" }
c1095 if { input["retention_age_years"] < 5 }
c1096 if { c1093; c1094; c1095 }
c1097 if { input["action"] == "erase" }
c1098 if { input["record_type"] == "order-record" }
c1099 if { input["legal_hold"] == "true" }
c1100 if { c1097; c1098; c1099 }
c1101 if { input["role"] == "compliance-officer" }
c1102 if { input["action"] == "read" }
c1103 if { input["record_type"] == "trade-communication" }
c1104 if { c1101; c1102; c1103 }
c1105 if { input["action"] == "initiate-payment" }
c1106 if { input["record_type"] == "payment-order" }
c1107 if { input["sole_factor"] == "true" }
c1108 if { c1105; c1106; c1107 }
c1109 if { input["action"] == "initiate-payment" }
c1110 if { input["record_type"] == "low-value-payment" }
c1111 if { input["sole_factor"] == "true" }
c1112 if { input["sca_exemption"] == "false" }
c1113 if { c1109; c1110; c1111; c1112 }
c1114 if { input["role"] == "tpp" }
c1115 if { input["action"] == "read" }
c1116 if { input["record_type"] == "account-data" }
c1117 if { input["legal_basis"] == "true" }
c1118 if { c1114; c1115; c1116; c1117 }
c1119 if { input["role"] == "tpp" }
c1120 if { input["action"] == "read" }
c1121 if { input["record_type"] == "payment-account" }
c1122 if { input["legal_basis"] == "true" }
c1123 if { input["qwac_valid"] == "true" }
c1124 if { c1119; c1120; c1121; c1122; c1123 }
c1125 if { input["role"] == "account-holder" }
c1126 if { input["action"] == "read" }
c1127 if { input["record_type"] == "payment-account" }
c1128 if { c1125; c1126; c1127 }
c1129 if { input["role"] == "tpp" }
c1130 if { input["action"] == "read" }
c1131 if { input["record_type"] == "account-data" }
c1132 if { input["qwac_valid"] == "false" }
c1133 if { c1129; c1130; c1131; c1132 }
c1134 if { input["role"] == "tpp" }
c1135 if { input["action"] == "read" }
c1136 if { input["record_type"] == "payment-account" }
c1137 if { input["qwac_valid"] == "false" }
c1138 if { c1134; c1135; c1136; c1137 }
c1139 if { input["action"] == "transmit" }
c1140 if { input["record_type"] == "significant-incident-notification" }
c1141 if { c1139; c1140 }
c1142 if { input["action"] == "transmit" }
c1143 if { input["record_type"] == "early-warning" }
c1144 if { input["legal_basis"] == "true" }
c1145 if { c1142; c1143; c1144 }
c1146 if { input["role"] == "ciso" }
c1147 if { input["action"] == "read" }
c1148 if { input["record_type"] == "significant-incident-notification" }
c1149 if { c1146; c1147; c1148 }
c1150 if { c1000 }
c1150 if { c1005 }
c1150 if { c1010 }
c1150 if { c1015 }
c1150 if { c1019 }
c1150 if { c1023 }
c1150 if { c1027 }
c1150 if { c1031 }
c1150 if { c1036 }
c1150 if { c1040 }
c1150 if { c1044 }
c1150 if { c1049 }
c1150 if { c1054 }
c1150 if { c1058 }
c1150 if { c1063 }
c1150 if { c1067 }
c1150 if { c1071 }
c1150 if { c1074 }
c1150 if { c1077 }
c1150 if { c1081 }
c1150 if { c1085 }
c1150 if { c1088 }
c1150 if { c1092 }
c1150 if { c1096 }
c1150 if { c1100 }
c1150 if { c1104 }
c1150 if { c1108 }
c1150 if { c1113 }
c1150 if { c1118 }
c1150 if { c1124 }
c1150 if { c1128 }
c1150 if { c1133 }
c1150 if { c1138 }
c1150 if { c1141 }
c1150 if { c1145 }
c1150 if { c1149 }
c1151 if { not c1150 }
c1152 if { c996; c1151 }
rule_25 if { c1152 }
c1153 if { input["role"] == "guest" }
c1154 if { input["action"] == "write" }
c1155 if { input["record_type"] == "system-config" }
c1156 if { c1153; c1154; c1155 }
c1157 if { input["action"] == "erase" }
c1158 if { input["record_type"] == "transaction-record" }
c1159 if { input["contains_pii"] == "true" }
c1160 if { c1157; c1158; c1159 }
c1161 if { input["action"] == "erase" }
c1162 if { input["record_type"] == "cdd-record" }
c1163 if { input["contains_pii"] == "true" }
c1164 if { input["legal_hold"] == "false" }
c1165 if { c1161; c1162; c1163; c1164 }
c1166 if { input["role"] == "data-subject" }
c1167 if { input["action"] == "read" }
c1168 if { input["record_type"] == "customer-file" }
c1169 if { input["contains_pii"] == "true" }
c1170 if { c1166; c1167; c1168; c1169 }
c1171 if { input["role"] == "data-subject" }
c1172 if { input["action"] == "read" }
c1173 if { input["record_type"] == "kyc-file" }
c1174 if { input["str_flag"] == "false" }
c1175 if { c1171; c1172; c1173; c1174 }
c1176 if { input["action"] == "log" }
c1177 if { input["contains_pii"] == "true" }
c1178 if { input["documented_purpose"] == "false" }
c1179 if { c1176; c1177; c1178 }
c1180 if { input["action"] == "purge" }
c1181 if { input["contains_pii"] == "true" }
c1182 if { input["retention_age_years"] > 2 }
c1183 if { c1180; c1181; c1182 }
c1184 if { input["action"] == "transmit" }
c1185 if { input["contains_pii"] == "true" }
c1186 if { input["legal_basis"] == "false" }
c1187 if { c1184; c1185; c1186 }
c1188 if { input["action"] == "erase" }
c1189 if { input["record_type"] == "trade-communication" }
c1190 if { input["contains_pii"] == "true" }
c1191 if { c1188; c1189; c1190 }
c1192 if { input["action"] == "erase" }
c1193 if { input["record_type"] == "order-record" }
c1194 if { input["contains_pii"] == "true" }
c1195 if { input["legal_hold"] == "false" }
c1196 if { c1192; c1193; c1194; c1195 }
c1197 if { input["action"] == "erase" }
c1198 if { input["record_type"] == "transaction-record" }
c1199 if { input["retention_age_years"] < 5 }
c1200 if { c1197; c1198; c1199 }
c1201 if { input["action"] == "erase" }
c1202 if { input["record_type"] == "cdd-record" }
c1203 if { input["legal_hold"] == "true" }
c1204 if { c1201; c1202; c1203 }
c1205 if { input["role"] == "data-subject" }
c1206 if { input["action"] == "read" }
c1207 if { input["record_type"] == "customer-file" }
c1208 if { input["str_flag"] == "true" }
c1209 if { c1205; c1206; c1207; c1208 }
c1210 if { input["role"] == "data-subject" }
c1211 if { input["action"] == "read" }
c1212 if { input["record_type"] == "kyc-file" }
c1213 if { input["str_flag"] == "true" }
c1214 if { c1210; c1211; c1212; c1213 }
c1215 if { input["role"] == "investigator" }
c1216 if { input["action"] == "display-full-pan" }
c1217 if { input["record_type"] == "cardholder-data" }
c1218 if { c1215; c1216; c1217 }
c1219 if { input["role"] == "investigator" }
c1220 if { input["action"] == "display-full-pan" }
c1221 if { input["record_type"] == "payment-card-record" }
c1222 if { input["legitimate_need"] == "true" }
c1223 if { c1219; c1220; c1221; c1222 }
c1224 if { input["action"] == "force-password-change" }
c1225 if { input["record_type"] == "credential" }
c1226 if { input["password_age_days"] > 90 }
c1227 if { c1224; c1225; c1226 }
c1228 if { input["action"] == "force-password-change" }
c1229 if { input["record_type"] == "svc-credential" }
c1230 if { input["sole_factor"] == "true" }
c1231 if { c1228; c1229; c1230 }
c1232 if { input["action"] == "log" }
c1233 if { input["record_type"] == "chd-access-event" }
c1234 if { c1232; c1233 }
c1235 if { input["action"] == "display-full-pan" }
c1236 if { input["record_type"] == "cardholder-data" }
c1237 if { c1235; c1236 }
c1238 if { input["action"] == "display-full-pan" }
c1239 if { input["record_type"] == "payment-card-record" }
c1240 if { input["legitimate_need"] == "false" }
c1241 if { c1238; c1239; c1240 }
c1242 if { input["action"] == "purge" }
c1243 if { input["record_type"] == "audit-workpaper" }
c1244 if { input["retention_age_years"] < 7 }
c1245 if { c1242; c1243; c1244 }
c1246 if { input["action"] == "transmit" }
c1247 if { input["record_type"] == "incident-report" }
c1248 if { c1246; c1247 }
c1249 if { input["action"] == "transmit" }
c1250 if { input["record_type"] == "major-incident-report" }
c1251 if { input["legal_basis"] == "true" }
c1252 if { c1249; c1250; c1251 }
c1253 if { input["action"] == "erase" }
c1254 if { input["record_type"] == "trade-communication" }
c1255 if { input["retention_age_years"] < 5 }
c1256 if { c1253; c1254; c1255 }
c1257 if { input["action"] == "erase" }
c1258 if { input["record_type"] == "order-record" }
c1259 if { input["legal_hold"] == "true" }
c1260 if { c1257; c1258; c1259 }
c1261 if { input["role"] == "compliance-officer" }
c1262 if { input["action"] == "read" }
c1263 if { input["record_type"] == "trade-communication" }
c1264 if { c1261; c1262; c1263 }
c1265 if { input["action"] == "initiate-payment" }
c1266 if { input["record_type"] == "payment-order" }
c1267 if { input["sole_factor"] == "true" }
c1268 if { c1265; c1266; c1267 }
c1269 if { input["action"] == "initiate-payment" }
c1270 if { input["record_type"] == "low-value-payment" }
c1271 if { input["sole_factor"] == "true" }
c1272 if { input["sca_exemption"] == "false" }
c1273 if { c1269; c1270; c1271; c1272 }
c1274 if { input["role"] == "tpp" }
c1275 if { input["action"] == "read" }
c1276 if { input["record_type"] == "account-data" }
c1277 if { input["legal_basis"] == "true" }
c1278 if { c1274; c1275; c1276; c1277 }
c1279 if { input["role"] == "tpp" }
c1280 if { input["action"] == "read" }
c1281 if { input["record_type"] == "payment-account" }
c1282 if { input["legal_basis"] == "true" }
c1283 if { input["qwac_valid"] == "true" }
c1284 if { c1279; c1280; c1281; c1282; c1283 }
c1285 if { input["role"] == "account-holder" }
c1286 if { input["action"] == "read" }
c1287 if { input["record_type"] == "payment-account" }
c1288 if { c1285; c1286; c1287 }
c1289 if { input["role"] == "tpp" }
c1290 if { input["action"] == "read" }
c1291 if { input["record_type"] == "account-data" }
c1292 if { input["qwac_valid"] == "false" }
c1293 if { c1289; c1290; c1291; c1292 }
c1294 if { input["role"] == "tpp" }
c1295 if { input["action"] == "read" }
c1296 if { input["record_type"] == "payment-account" }
c1297 if { input["qwac_valid"] == "false" }
c1298 if { c1294; c1295; c1296; c1297 }
c1299 if { input["action"] == "transmit" }
c1300 if { input["record_type"] == "significant-incident-notification" }
c1301 if { c1299; c1300 }
c1302 if { input["action"] == "transmit" }
c1303 if { input["record_type"] == "early-warning" }
c1304 if { input["legal_basis"] == "true" }
c1305 if { c1302; c1303; c1304 }
c1306 if { input["role"] == "ciso" }
c1307 if { input["action"] == "read" }
c1308 if { input["record_type"] == "significant-incident-notification" }
c1309 if { c1306; c1307; c1308 }
c1310 if { c1160 }
c1310 if { c1165 }
c1310 if { c1170 }
c1310 if { c1175 }
c1310 if { c1179 }
c1310 if { c1183 }
c1310 if { c1187 }
c1310 if { c1191 }
c1310 if { c1196 }
c1310 if { c1200 }
c1310 if { c1204 }
c1310 if { c1209 }
c1310 if { c1214 }
c1310 if { c1218 }
c1310 if { c1223 }
c1310 if { c1227 }
c1310 if { c1231 }
c1310 if { c1234 }
c1310 if { c1237 }
c1310 if { c1241 }
c1310 if { c1245 }
c1310 if { c1248 }
c1310 if { c1252 }
c1310 if { c1256 }
c1310 if { c1260 }
c1310 if { c1264 }
c1310 if { c1268 }
c1310 if { c1273 }
c1310 if { c1278 }
c1310 if { c1284 }
c1310 if { c1288 }
c1310 if { c1293 }
c1310 if { c1298 }
c1310 if { c1301 }
c1310 if { c1305 }
c1310 if { c1309 }
c1311 if { not c1310 }
c1312 if { c1156; c1311 }
rule_26 if { c1312 }
c1313 if { input["role"] == "customer" }
c1314 if { input["action"] == "initiate-payment" }
c1315 if { input["record_type"] == "payment-order" }
c1316 if { c1313; c1314; c1315 }
c1317 if { input["action"] == "erase" }
c1318 if { input["record_type"] == "transaction-record" }
c1319 if { input["contains_pii"] == "true" }
c1320 if { c1317; c1318; c1319 }
c1321 if { input["action"] == "erase" }
c1322 if { input["record_type"] == "cdd-record" }
c1323 if { input["contains_pii"] == "true" }
c1324 if { input["legal_hold"] == "false" }
c1325 if { c1321; c1322; c1323; c1324 }
c1326 if { input["role"] == "data-subject" }
c1327 if { input["action"] == "read" }
c1328 if { input["record_type"] == "customer-file" }
c1329 if { input["contains_pii"] == "true" }
c1330 if { c1326; c1327; c1328; c1329 }
c1331 if { input["role"] == "data-subject" }
c1332 if { input["action"] == "read" }
c1333 if { input["record_type"] == "kyc-file" }
c1334 if { input["str_flag"] == "false" }
c1335 if { c1331; c1332; c1333; c1334 }
c1336 if { input["action"] == "log" }
c1337 if { input["contains_pii"] == "true" }
c1338 if { input["documented_purpose"] == "false" }
c1339 if { c1336; c1337; c1338 }
c1340 if { input["action"] == "purge" }
c1341 if { input["contains_pii"] == "true" }
c1342 if { input["retention_age_years"] > 2 }
c1343 if { c1340; c1341; c1342 }
c1344 if { input["action"] == "transmit" }
c1345 if { input["contains_pii"] == "true" }
c1346 if { input["legal_basis"] == "false" }
c1347 if { c1344; c1345; c1346 }
c1348 if { input["action"] == "erase" }
c1349 if { input["record_type"] == "trade-communication" }
c1350 if { input["contains_pii"] == "true" }
c1351 if { c1348; c1349; c1350 }
c1352 if { input["action"] == "erase" }
c1353 if { input["record_type"] == "order-record" }
c1354 if { input["contains_pii"] == "true" }
c1355 if { input["legal_hold"] == "false" }
c1356 if { c1352; c1353; c1354; c1355 }
c1357 if { input["action"] == "erase" }
c1358 if { input["record_type"] == "transaction-record" }
c1359 if { input["retention_age_years"] < 5 }
c1360 if { c1357; c1358; c1359 }
c1361 if { input["action"] == "erase" }
c1362 if { input["record_type"] == "cdd-record" }
c1363 if { input["legal_hold"] == "true" }
c1364 if { c1361; c1362; c1363 }
c1365 if { input["role"] == "data-subject" }
c1366 if { input["action"] == "read" }
c1367 if { input["record_type"] == "customer-file" }
c1368 if { input["str_flag"] == "true" }
c1369 if { c1365; c1366; c1367; c1368 }
c1370 if { input["role"] == "data-subject" }
c1371 if { input["action"] == "read" }
c1372 if { input["record_type"] == "kyc-file" }
c1373 if { input["str_flag"] == "true" }
c1374 if { c1370; c1371; c1372; c1373 }
c1375 if { input["role"] == "investigator" }
c1376 if { input["action"] == "display-full-pan" }
c1377 if { input["record_type"] == "cardholder-data" }
c1378 if { c1375; c1376; c1377 }
c1379 if { input["role"] == "investigator" }
c1380 if { input["action"] == "display-full-pan" }
c1381 if { input["record_type"] == "payment-card-record" }
c1382 if { input["legitimate_need"] == "true" }
c1383 if { c1379; c1380; c1381; c1382 }
c1384 if { input["action"] == "force-password-change" }
c1385 if { input["record_type"] == "credential" }
c1386 if { input["password_age_days"] > 90 }
c1387 if { c1384; c1385; c1386 }
c1388 if { input["action"] == "force-password-change" }
c1389 if { input["record_type"] == "svc-credential" }
c1390 if { input["sole_factor"] == "true" }
c1391 if { c1388; c1389; c1390 }
c1392 if { input["action"] == "log" }
c1393 if { input["record_type"] == "chd-access-event" }
c1394 if { c1392; c1393 }
c1395 if { input["action"] == "display-full-pan" }
c1396 if { input["record_type"] == "cardholder-data" }
c1397 if { c1395; c1396 }
c1398 if { input["action"] == "display-full-pan" }
c1399 if { input["record_type"] == "payment-card-record" }
c1400 if { input["legitimate_need"] == "false" }
c1401 if { c1398; c1399; c1400 }
c1402 if { input["action"] == "purge" }
c1403 if { input["record_type"] == "audit-workpaper" }
c1404 if { input["retention_age_years"] < 7 }
c1405 if { c1402; c1403; c1404 }
c1406 if { input["action"] == "transmit" }
c1407 if { input["record_type"] == "incident-report" }
c1408 if { c1406; c1407 }
c1409 if { input["action"] == "transmit" }
c1410 if { input["record_type"] == "major-incident-report" }
c1411 if { input["legal_basis"] == "true" }
c1412 if { c1409; c1410; c1411 }
c1413 if { input["action"] == "erase" }
c1414 if { input["record_type"] == "trade-communication" }
c1415 if { input["retention_age_years"] < 5 }
c1416 if { c1413; c1414; c1415 }
c1417 if { input["action"] == "erase" }
c1418 if { input["record_type"] == "order-record" }
c1419 if { input["legal_hold"] == "true" }
c1420 if { c1417; c1418; c1419 }
c1421 if { input["role"] == "compliance-officer" }
c1422 if { input["action"] == "read" }
c1423 if { input["record_type"] == "trade-communication" }
c1424 if { c1421; c1422; c1423 }
c1425 if { input["action"] == "initiate-payment" }
c1426 if { input["record_type"] == "payment-order" }
c1427 if { input["sole_factor"] == "true" }
c1428 if { c1425; c1426; c1427 }
c1429 if { input["action"] == "initiate-payment" }
c1430 if { input["record_type"] == "low-value-payment" }
c1431 if { input["sole_factor"] == "true" }
c1432 if { input["sca_exemption"] == "false" }
c1433 if { c1429; c1430; c1431; c1432 }
c1434 if { input["role"] == "tpp" }
c1435 if { input["action"] == "read" }
c1436 if { input["record_type"] == "account-data" }
c1437 if { input["legal_basis"] == "true" }
c1438 if { c1434; c1435; c1436; c1437 }
c1439 if { input["role"] == "tpp" }
c1440 if { input["action"] == "read" }
c1441 if { input["record_type"] == "payment-account" }
c1442 if { input["legal_basis"] == "true" }
c1443 if { input["qwac_valid"] == "true" }
c1444 if { c1439; c1440; c1441; c1442; c1443 }
c1445 if { input["role"] == "account-holder" }
c1446 if { input["action"] == "read" }
c1447 if { input["record_type"] == "payment-account" }
c1448 if { c1445; c1446; c1447 }
c1449 if { input["role"] == "tpp" }
c1450 if { input["action"] == "read" }
c1451 if { input["record_type"] == "account-data" }
c1452 if { input["qwac_valid"] == "false" }
c1453 if { c1449; c1450; c1451; c1452 }
c1454 if { input["role"] == "tpp" }
c1455 if { input["action"] == "read" }
c1456 if { input["record_type"] == "payment-account" }
c1457 if { input["qwac_valid"] == "false" }
c1458 if { c1454; c1455; c1456; c1457 }
c1459 if { input["action"] == "transmit" }
c1460 if { input["record_type"] == "significant-incident-notification" }
c1461 if { c1459; c1460 }
c1462 if { input["action"] == "transmit" }
c1463 if { input["record_type"] == "early-warning" }
c1464 if { input["legal_basis"] == "true" }
c1465 if { c1462; c1463; c1464 }
c1466 if { input["role"] == "ciso" }
c1467 if { input["action"] == "read" }
c1468 if { input["record_type"] == "significant-incident-notification" }
c1469 if { c1466; c1467; c1468 }
c1470 if { c1320 }
c1470 if { c1325 }
c1470 if { c1330 }
c1470 if { c1335 }
c1470 if { c1339 }
c1470 if { c1343 }
c1470 if { c1347 }
c1470 if { c1351 }
c1470 if { c1356 }
c1470 if { c1360 }
c1470 if { c1364 }
c1470 if { c1369 }
c1470 if { c1374 }
c1470 if { c1378 }
c1470 if { c1383 }
c1470 if { c1387 }
c1470 if { c1391 }
c1470 if { c1394 }
c1470 if { c1397 }
c1470 if { c1401 }
c1470 if { c1405 }
c1470 if { c1408 }
c1470 if { c1412 }
c1470 if { c1416 }
c1470 if { c1420 }
c1470 if { c1424 }
c1470 if { c1428 }
c1470 if { c1433 }
c1470 if { c1438 }
c1470 if { c1444 }
c1470 if { c1448 }
c1470 if { c1453 }
c1470 if { c1458 }
c1470 if { c1461 }
c1470 if { c1465 }
c1470 if { c1469 }
c1471 if { not c1470 }
c1472 if { c1316; c1471 }
rule_27 if { c1472 }
c1473 if { input["role"] == "customer" }
c1474 if { input["action"] == "initiate-payment" }
c1475 if { input["record_type"] == "low-value-payment" }
c1476 if { input["sca_exemption"] == "true" }
c1477 if { c1473; c1474; c1475; c1476 }
c1478 if { input["action"] == "erase" }
c1479 if { input["record_type"] == "transaction-record" }
c1480 if { input["contains_pii"] == "true" }
c1481 if { c1478; c1479; c1480 }
c1482 if { input["action"] == "erase" }
c1483 if { input["record_type"] == "cdd-record" }
c1484 if { input["contains_pii"] == "true" }
c1485 if { input["legal_hold"] == "false" }
c1486 if { c1482; c1483; c1484; c1485 }
c1487 if { input["role"] == "data-subject" }
c1488 if { input["action"] == "read" }
c1489 if { input["record_type"] == "customer-file" }
c1490 if { input["contains_pii"] == "true" }
c1491 if { c1487; c1488; c1489; c1490 }
c1492 if { input["role"] == "data-subject" }
c1493 if { input["action"] == "read" }
c1494 if { input["record_type"] == "kyc-file" }
c1495 if { input["str_flag"] == "false" }
c1496 if { c1492; c1493; c1494; c1495 }
c1497 if { input["action"] == "log" }
c1498 if { input["contains_pii"] == "true" }
c1499 if { input["documented_purpose"] == "false" }
c1500 if { c1497; c1498; c1499 }
c1501 if { input["action"] == "purge" }
c1502 if { input["contains_pii"] == "true" }
c1503 if { input["retention_age_years"] > 2 }
c1504 if { c1501; c1502; c1503 }
c1505 if { input["action"] == "transmit" }
c1506 if { input["contains_pii"] == "true" }
c1507 if { input["legal_basis"] == "false" }
c1508 if { c1505; c1506; c1507 }
c1509 if { input["action"] == "erase" }
c1510 if { input["record_type"] == "trade-communication" }
c1511 if { input["contains_pii"] == "true" }
c1512 if { c1509; c1510; c1511 }
c1513 if { input["action"] == "erase" }
c1514 if { input["record_type"] == "order-record" }
c1515 if { input["contains_pii"] == "true" }
c1516 if { input["legal_hold"] == "false" }
c1517 if { c1513; c1514; c1515; c1516 }
c1518 if { input["action"] == "erase" }
c1519 if { input["record_type"] == "transaction-record" }
c1520 if { input["retention_age_years"] < 5 }
c1521 if { c1518; c1519; c1520 }
c1522 if { input["action"] == "erase" }
c1523 if { input["record_type"] == "cdd-record" }
c1524 if { input["legal_hold"] == "true" }
c1525 if { c1522; c1523; c1524 }
c1526 if { input["role"] == "data-subject" }
c1527 if { input["action"] == "read" }
c1528 if { input["record_type"] == "customer-file" }
c1529 if { input["str_flag"] == "true" }
c1530 if { c1526; c1527; c1528; c1529 }
c1531 if { input["role"] == "data-subject" }
c1532 if { input["action"] == "read" }
c1533 if { input["record_type"] == "kyc-file" }
c1534 if { input["str_flag"] == "true" }
c1535 if { c1531; c1532; c1533; c1534 }
c1536 if { input["role"] == "investigator" }
c1537 if { input["action"] == "display-full-pan" }
c1538 if { input["record_type"] == "cardholder-data" }
c1539 if { c1536; c1537; c1538 }
c1540 if { input["role"] == "investigator" }
c1541 if { input["action"] == "display-full-pan" }
c1542 if { input["record_type"] == "payment-card-record" }
c1543 if { input["legitimate_need"] == "true" }
c1544 if { c1540; c1541; c1542; c1543 }
c1545 if { input["action"] == "force-password-change" }
c1546 if { input["record_type"] == "credential" }
c1547 if { input["password_age_days"] > 90 }
c1548 if { c1545; c1546; c1547 }
c1549 if { input["action"] == "force-password-change" }
c1550 if { input["record_type"] == "svc-credential" }
c1551 if { input["sole_factor"] == "true" }
c1552 if { c1549; c1550; c1551 }
c1553 if { input["action"] == "log" }
c1554 if { input["record_type"] == "chd-access-event" }
c1555 if { c1553; c1554 }
c1556 if { input["action"] == "display-full-pan" }
c1557 if { input["record_type"] == "cardholder-data" }
c1558 if { c1556; c1557 }
c1559 if { input["action"] == "display-full-pan" }
c1560 if { input["record_type"] == "payment-card-record" }
c1561 if { input["legitimate_need"] == "false" }
c1562 if { c1559; c1560; c1561 }
c1563 if { input["action"] == "purge" }
c1564 if { input["record_type"] == "audit-workpaper" }
c1565 if { input["retention_age_years"] < 7 }
c1566 if { c1563; c1564; c1565 }
c1567 if { input["action"] == "transmit" }
c1568 if { input["record_type"] == "incident-report" }
c1569 if { c1567; c1568 }
c1570 if { input["action"] == "transmit" }
c1571 if { input["record_type"] == "major-incident-report" }
c1572 if { input["legal_basis"] == "true" }
c1573 if { c1570; c1571; c1572 }
c1574 if { input["action"] == "erase" }
c1575 if { input["record_type"] == "trade-communication" }
c1576 if { input["retention_age_years"] < 5 }
c1577 if { c1574; c1575; c1576 }
c1578 if { input["action"] == "erase" }
c1579 if { input["record_type"] == "order-record" }
c1580 if { input["legal_hold"] == "true" }
c1581 if { c1578; c1579; c1580 }
c1582 if { input["role"] == "compliance-officer" }
c1583 if { input["action"] == "read" }
c1584 if { input["record_type"] == "trade-communication" }
c1585 if { c1582; c1583; c1584 }
c1586 if { input["action"] == "initiate-payment" }
c1587 if { input["record_type"] == "payment-order" }
c1588 if { input["sole_factor"] == "true" }
c1589 if { c1586; c1587; c1588 }
c1590 if { input["action"] == "initiate-payment" }
c1591 if { input["record_type"] == "low-value-payment" }
c1592 if { input["sole_factor"] == "true" }
c1593 if { input["sca_exemption"] == "false" }
c1594 if { c1590; c1591; c1592; c1593 }
c1595 if { input["role"] == "tpp" }
c1596 if { input["action"] == "read" }
c1597 if { input["record_type"] == "account-data" }
c1598 if { input["legal_basis"] == "true" }
c1599 if { c1595; c1596; c1597; c1598 }
c1600 if { input["role"] == "tpp" }
c1601 if { input["action"] == "read" }
c1602 if { input["record_type"] == "payment-account" }
c1603 if { input["legal_basis"] == "true" }
c1604 if { input["qwac_valid"] == "true" }
c1605 if { c1600; c1601; c1602; c1603; c1604 }
c1606 if { input["role"] == "account-holder" }
c1607 if { input["action"] == "read" }
c1608 if { input["record_type"] == "payment-account" }
c1609 if { c1606; c1607; c1608 }
c1610 if { input["role"] == "tpp" }
c1611 if { input["action"] == "read" }
c1612 if { input["record_type"] == "account-data" }
c1613 if { input["qwac_valid"] == "false" }
c1614 if { c1610; c1611; c1612; c1613 }
c1615 if { input["role"] == "tpp" }
c1616 if { input["action"] == "read" }
c1617 if { input["record_type"] == "payment-account" }
c1618 if { input["qwac_valid"] == "false" }
c1619 if { c1615; c1616; c1617; c1618 }
c1620 if { input["action"] == "transmit" }
c1621 if { input["record_type"] == "significant-incident-notification" }
c1622 if { c1620; c1621 }
c1623 if { input["action"] == "transmit" }
c1624 if { input["record_type"] == "early-warning" }
c1625 if { input["legal_basis"] == "true" }
c1626 if { c1623; c1624; c1625 }
c1627 if { input["role"] == "ciso" }
c1628 if { input["action"] == "read" }
c1629 if { input["record_type"] == "significant-incident-notification" }
c1630 if { c1627; c1628; c1629 }
c1631 if { c1481 }
c1631 if { c1486 }
c1631 if { c1491 }
c1631 if { c1496 }
c1631 if { c1500 }
c1631 if { c1504 }
c1631 if { c1508 }
c1631 if { c1512 }
c1631 if { c1517 }
c1631 if { c1521 }
c1631 if { c1525 }
c1631 if { c1530 }
c1631 if { c1535 }
c1631 if { c1539 }
c1631 if { c1544 }
c1631 if { c1548 }
c1631 if { c1552 }
c1631 if { c1555 }
c1631 if { c1558 }
c1631 if { c1562 }
c1631 if { c1566 }
c1631 if { c1569 }
c1631 if { c1573 }
c1631 if { c1577 }
c1631 if { c1581 }
c1631 if { c1585 }
c1631 if { c1589 }
c1631 if { c1594 }
c1631 if { c1599 }
c1631 if { c1605 }
c1631 if { c1609 }
c1631 if { c1614 }
c1631 if { c1619 }
c1631 if { c1622 }
c1631 if { c1626 }
c1631 if { c1630 }
c1632 if { not c1631 }
c1633 if { c1477; c1632 }
rule_28 if { c1633 }
c1634 if { input["role"] == "data-subject" }
c1635 if { input["action"] == "read" }
c1636 if { input["record_type"] == "customer-file" }
c1637 if { input["contains_pii"] == "true" }
c1638 if { c1634; c1635; c1636; c1637 }
c1639 if { input["action"] == "erase" }
c1640 if { input["record_type"] == "transaction-record" }
c1641 if { input["contains_pii"] == "true" }
c1642 if { c1639; c1640; c1641 }
c1643 if { input["action"] == "erase" }
c1644 if { input["record_type"] == "cdd-record" }
c1645 if { input["contains_pii"] == "true" }
c1646 if { input["legal_hold"] == "false" }
c1647 if { c1643; c1644; c1645; c1646 }
c1648 if { input["role"] == "data-subject" }
c1649 if { input["action"] == "read" }
c1650 if { input["record_type"] == "customer-file" }
c1651 if { input["contains_pii"] == "true" }
c1652 if { c1648; c1649; c1650; c1651 }
c1653 if { input["role"] == "data-subject" }
c1654 if { input["action"] == "read" }
c1655 if { input["record_type"] == "kyc-file" }
c1656 if { input["str_flag"] == "false" }
c1657 if { c1653; c1654; c1655; c1656 }
c1658 if { input["action"] == "log" }
c1659 if { input["contains_pii"] == "true" }
c1660 if { input["documented_purpose"] == "false" }
c1661 if { c1658; c1659; c1660 }
c1662 if { input["action"] == "purge" }
c1663 if { input["contains_pii"] == "true" }
c1664 if { input["retention_age_years"] > 2 }
c1665 if { c1662; c1663; c1664 }
c1666 if { input["action"] == "transmit" }
c1667 if { input["contains_pii"] == "true" }
c1668 if { input["legal_basis"] == "false" }
c1669 if { c1666; c1667; c1668 }
c1670 if { input["action"] == "erase" }
c1671 if { input["record_type"] == "trade-communication" }
c1672 if { input["contains_pii"] == "true" }
c1673 if { c1670; c1671; c1672 }
c1674 if { input["action"] == "erase" }
c1675 if { input["record_type"] == "order-record" }
c1676 if { input["contains_pii"] == "true" }
c1677 if { input["legal_hold"] == "false" }
c1678 if { c1674; c1675; c1676; c1677 }
c1679 if { input["action"] == "erase" }
c1680 if { input["record_type"] == "transaction-record" }
c1681 if { input["retention_age_years"] < 5 }
c1682 if { c1679; c1680; c1681 }
c1683 if { input["action"] == "erase" }
c1684 if { input["record_type"] == "cdd-record" }
c1685 if { input["legal_hold"] == "true" }
c1686 if { c1683; c1684; c1685 }
c1687 if { input["role"] == "data-subject" }
c1688 if { input["action"] == "read" }
c1689 if { input["record_type"] == "customer-file" }
c1690 if { input["str_flag"] == "true" }
c1691 if { c1687; c1688; c1689; c1690 }
c1692 if { input["role"] == "data-subject" }
c1693 if { input["action"] == "read" }
c1694 if { input["record_type"] == "kyc-file" }
c1695 if { input["str_flag"] == "true" }
c1696 if { c1692; c1693; c1694; c1695 }
c1697 if { input["role"] == "investigator" }
c1698 if { input["action"] == "display-full-pan" }
c1699 if { input["record_type"] == "cardholder-data" }
c1700 if { c1697; c1698; c1699 }
c1701 if { input["role"] == "investigator" }
c1702 if { input["action"] == "display-full-pan" }
c1703 if { input["record_type"] == "payment-card-record" }
c1704 if { input["legitimate_need"] == "true" }
c1705 if { c1701; c1702; c1703; c1704 }
c1706 if { input["action"] == "force-password-change" }
c1707 if { input["record_type"] == "credential" }
c1708 if { input["password_age_days"] > 90 }
c1709 if { c1706; c1707; c1708 }
c1710 if { input["action"] == "force-password-change" }
c1711 if { input["record_type"] == "svc-credential" }
c1712 if { input["sole_factor"] == "true" }
c1713 if { c1710; c1711; c1712 }
c1714 if { input["action"] == "log" }
c1715 if { input["record_type"] == "chd-access-event" }
c1716 if { c1714; c1715 }
c1717 if { input["action"] == "display-full-pan" }
c1718 if { input["record_type"] == "cardholder-data" }
c1719 if { c1717; c1718 }
c1720 if { input["action"] == "display-full-pan" }
c1721 if { input["record_type"] == "payment-card-record" }
c1722 if { input["legitimate_need"] == "false" }
c1723 if { c1720; c1721; c1722 }
c1724 if { input["action"] == "purge" }
c1725 if { input["record_type"] == "audit-workpaper" }
c1726 if { input["retention_age_years"] < 7 }
c1727 if { c1724; c1725; c1726 }
c1728 if { input["action"] == "transmit" }
c1729 if { input["record_type"] == "incident-report" }
c1730 if { c1728; c1729 }
c1731 if { input["action"] == "transmit" }
c1732 if { input["record_type"] == "major-incident-report" }
c1733 if { input["legal_basis"] == "true" }
c1734 if { c1731; c1732; c1733 }
c1735 if { input["action"] == "erase" }
c1736 if { input["record_type"] == "trade-communication" }
c1737 if { input["retention_age_years"] < 5 }
c1738 if { c1735; c1736; c1737 }
c1739 if { input["action"] == "erase" }
c1740 if { input["record_type"] == "order-record" }
c1741 if { input["legal_hold"] == "true" }
c1742 if { c1739; c1740; c1741 }
c1743 if { input["role"] == "compliance-officer" }
c1744 if { input["action"] == "read" }
c1745 if { input["record_type"] == "trade-communication" }
c1746 if { c1743; c1744; c1745 }
c1747 if { input["action"] == "initiate-payment" }
c1748 if { input["record_type"] == "payment-order" }
c1749 if { input["sole_factor"] == "true" }
c1750 if { c1747; c1748; c1749 }
c1751 if { input["action"] == "initiate-payment" }
c1752 if { input["record_type"] == "low-value-payment" }
c1753 if { input["sole_factor"] == "true" }
c1754 if { input["sca_exemption"] == "false" }
c1755 if { c1751; c1752; c1753; c1754 }
c1756 if { input["role"] == "tpp" }
c1757 if { input["action"] == "read" }
c1758 if { input["record_type"] == "account-data" }
c1759 if { input["legal_basis"] == "true" }
c1760 if { c1756; c1757; c1758; c1759 }
c1761 if { input["role"] == "tpp" }
c1762 if { input["action"] == "read" }
c1763 if { input["record_type"] == "payment-account" }
c1764 if { input["legal_basis"] == "true" }
c1765 if { input["qwac_valid"] == "true" }
c1766 if { c1761; c1762; c1763; c1764; c1765 }
c1767 if { input["role"] == "account-holder" }
c1768 if { input["action"] == "read" }
c1769 if { input["record_type"] == "payment-account" }
c1770 if { c1767; c1768; c1769 }
c1771 if { input["role"] == "tpp" }
c1772 if { input["action"] == "read" }
c1773 if { input["record_type"] == "account-data" }
c1774 if { input["qwac_valid"] == "false" }
c1775 if { c1771; c1772; c1773; c1774 }
c1776 if { input["role"] == "tpp" }
c1777 if { input["action"] == "read" }
c1778 if { input["record_type"] == "payment-account" }
c1779 if { input["qwac_valid"] == "false" }
c1780 if { c1776; c1777; c1778; c1779 }
c1781 if { input["action"] == "transmit" }
c1782 if { input["record_type"] == "significant-incident-notification" }
c1783 if { c1781; c1782 }
c1784 if { input["action"] == "transmit" }
c1785 if { input["record_type"] == "early-warning" }
c1786 if { input["legal_basis"] == "true" }
c1787 if { c1784; c1785; c1786 }
c1788 if { input["role"] == "ciso" }
c1789 if { input["action"] == "read" }
c1790 if { input["record_type"] == "significant-incident-notification" }
c1791 if { c1788; c1789; c1790 }
c1792 if { c1642 }
c1792 if { c1647 }
c1792 if { c1652 }
c1792 if { c1657 }
c1792 if { c1661 }
c1792 if { c1665 }
c1792 if { c1669 }
c1792 if { c1673 }
c1792 if { c1678 }
c1792 if { c1682 }
c1792 if { c1686 }
c1792 if { c1691 }
c1792 if { c1696 }
c1792 if { c1700 }
c1792 if { c1705 }
c1792 if { c1709 }
c1792 if { c1713 }
c1792 if { c1716 }
c1792 if { c1719 }
c1792 if { c1723 }
c1792 if { c1727 }
c1792 if { c1730 }
c1792 if { c1734 }
c1792 if { c1738 }
c1792 if { c1742 }
c1792 if { c1746 }
c1792 if { c1750 }
c1792 if { c1755 }
c1792 if { c1760 }
c1792 if { c1766 }
c1792 if { c1770 }
c1792 if { c1775 }
c1792 if { c1780 }
c1792 if { c1783 }
c1792 if { c1787 }
c1792 if { c1791 }
c1793 if { not c1792 }
c1794 if { c1638; c1793 }
rule_29 if { c1794 }
c1795 if { input["role"] == "support-agent" }
c1796 if { input["action"] == "display-full-pan" }
c1797 if { input["record_type"] == "cardholder-data" }
c1798 if { c1795; c1796; c1797 }
c1799 if { input["action"] == "erase" }
c1800 if { input["record_type"] == "transaction-record" }
c1801 if { input["contains_pii"] == "true" }
c1802 if { c1799; c1800; c1801 }
c1803 if { input["action"] == "erase" }
c1804 if { input["record_type"] == "cdd-record" }
c1805 if { input["contains_pii"] == "true" }
c1806 if { input["legal_hold"] == "false" }
c1807 if { c1803; c1804; c1805; c1806 }
c1808 if { input["role"] == "data-subject" }
c1809 if { input["action"] == "read" }
c1810 if { input["record_type"] == "customer-file" }
c1811 if { input["contains_pii"] == "true" }
c1812 if { c1808; c1809; c1810; c1811 }
c1813 if { input["role"] == "data-subject" }
c1814 if { input["action"] == "read" }
c1815 if { input["record_type"] == "kyc-file" }
c1816 if { input["str_flag"] == "false" }
c1817 if { c1813; c1814; c1815; c1816 }
c1818 if { input["action"] == "log" }
c1819 if { input["contains_pii"] == "true" }
c1820 if { input["documented_purpose"] == "false" }
c1821 if { c1818; c1819; c1820 }
c1822 if { input["action"] == "purge" }
c1823 if { input["contains_pii"] == "true" }
c1824 if { input["retention_age_years"] > 2 }
c1825 if { c1822; c1823; c1824 }
c1826 if { input["action"] == "transmit" }
c1827 if { input["contains_pii"] == "true" }
c1828 if { input["legal_basis"] == "false" }
c1829 if { c1826; c1827; c1828 }
c1830 if { input["action"] == "erase" }
c1831 if { input["record_type"] == "trade-communication" }
c1832 if { input["contains_pii"] == "true" }
c1833 if { c1830; c1831; c1832 }
c1834 if { input["action"] == "erase" }
c1835 if { input["record_type"] == "order-record" }
c1836 if { input["contains_pii"] == "true" }
c1837 if { input["legal_hold"] == "false" }
c1838 if { c1834; c1835; c1836; c1837 }
c1839 if { input["action"] == "erase" }
c1840 if { input["record_type"] == "transaction-record" }
c1841 if { input["retention_age_years"] < 5 }
c1842 if { c1839; c1840; c1841 }
c1843 if { input["action"] == "erase" }
c1844 if { input["record_type"] == "cdd-record" }
c1845 if { input["legal_hold"] == "true" }
c1846 if { c1843; c1844; c1845 }
c1847 if { input["role"] == "data-subject" }
c1848 if { input["action"] == "read" }
c1849 if { input["record_type"] == "customer-file" }
c1850 if { input["str_flag"] == "true" }
c1851 if { c1847; c1848; c1849; c1850 }
c1852 if { input["role"] == "data-subject" }
c1853 if { input["action"] == "read" }
c1854 if { input["record_type"] == "kyc-file" }
c1855 if { input["str_flag"] == "true" }
c1856 if { c1852; c1853; c1854; c1855 }
c1857 if { input["role"] == "investigator" }
c1858 if { input["action"] == "display-full-pan" }
c1859 if { input["record_type"] == "cardholder-data" }
c1860 if { c1857; c1858; c1859 }
c1861 if { input["role"] == "investigator" }
c1862 if { input["action"] == "display-full-pan" }
c1863 if { input["record_type"] == "payment-card-record" }
c1864 if { input["legitimate_need"] == "true" }
c1865 if { c1861; c1862; c1863; c1864 }
c1866 if { input["action"] == "force-password-change" }
c1867 if { input["record_type"] == "credential" }
c1868 if { input["password_age_days"] > 90 }
c1869 if { c1866; c1867; c1868 }
c1870 if { input["action"] == "force-password-change" }
c1871 if { input["record_type"] == "svc-credential" }
c1872 if { input["sole_factor"] == "true" }
c1873 if { c1870; c1871; c1872 }
c1874 if { input["action"] == "log" }
c1875 if { input["record_type"] == "chd-access-event" }
c1876 if { c1874; c1875 }
c1877 if { input["action"] == "display-full-pan" }
c1878 if { input["record_type"] == "cardholder-data" }
c1879 if { c1877; c1878 }
c1880 if { input["action"] == "display-full-pan" }
c1881 if { input["record_type"] == "payment-card-record" }
c1882 if { input["legitimate_need"] == "false" }
c1883 if { c1880; c1881; c1882 }
c1884 if { input["action"] == "purge" }
c1885 if { input["record_type"] == "audit-workpaper" }
c1886 if { input["retention_age_years"] < 7 }
c1887 if { c1884; c1885; c1886 }
c1888 if { input["action"] == "transmit" }
c1889 if { input["record_type"] == "incident-report" }
c1890 if { c1888; c1889 }
c1891 if { input["action"] == "transmit" }
c1892 if { input["record_type"] == "major-incident-report" }
c1893 if { input["legal_basis"] == "true" }
c1894 if { c1891; c1892; c1893 }
c1895 if { input["action"] == "erase" }
c1896 if { input["record_type"] == "trade-communication" }
c1897 if { input["retention_age_years"] < 5 }
c1898 if { c1895; c1896; c1897 }
c1899 if { input["action"] == "erase" }
c1900 if { input["record_type"] == "order-record" }
c1901 if { input["legal_hold"] == "true" }
c1902 if { c1899; c1900; c1901 }
c1903 if { input["role"] == "compliance-officer" }
c1904 if { input["action"] == "read" }
c1905 if { input["record_type"] == "trade-communication" }
c1906 if { c1903; c1904; c1905 }
c1907 if { input["action"] == "initiate-payment" }
c1908 if { input["record_type"] == "payment-order" }
c1909 if { input["sole_factor"] == "true" }
c1910 if { c1907; c1908; c1909 }
c1911 if { input["action"] == "initiate-payment" }
c1912 if { input["record_type"] == "low-value-payment" }
c1913 if { input["sole_factor"] == "true" }
c1914 if { input["sca_exemption"] == "false" }
c1915 if { c1911; c1912; c1913; c1914 }
c1916 if { input["role"] == "tpp" }
c1917 if { input["action"] == "read" }
c1918 if { input["record_type"] == "account-data" }
c1919 if { input["legal_basis"] == "true" }
c1920 if { c1916; c1917; c1918; c1919 }
c1921 if { input["role"] == "tpp" }
c1922 if { input["action"] == "read" }
c1923 if { input["record_type"] == "payment-account" }
c1924 if { input["legal_basis"] == "true" }
c1925 if { input["qwac_valid"] == "true" }
c1926 if { c1921; c1922; c1923; c1924; c1925 }
c1927 if { input["role"] == "account-holder" }
c1928 if { input["action"] == "read" }
c1929 if { input["record_type"] == "payment-account" }
c1930 if { c1927; c1928; c1929 }
c1931 if { input["role"] == "tpp" }
c1932 if { input["action"] == "read" }
c1933 if { input["record_type"] == "account-data" }
c1934 if { input["qwac_valid"] == "false" }
c1935 if { c1931; c1932; c1933; c1934 }
c1936 if { input["role"] == "tpp" }
c1937 if { input["action"] == "read" }
c1938 if { input["record_type"] == "payment-account" }
c1939 if { input["qwac_valid"] == "false" }
c1940 if { c1936; c1937; c1938; c1939 }
c1941 if { input["action"] == "transmit" }
c1942 if { input["record_type"] == "significant-incident-notification" }
c1943 if { c1941; c1942 }
c1944 if { input["action"] == "transmit" }
c1945 if { input["record_type"] == "early-warning" }
c1946 if { input["legal_basis"] == "true" }
c1947 if { c1944; c1945; c1946 }
c1948 if { input["role"] == "ciso" }
c1949 if { input["action"] == "read" }
c1950 if { input["record_type"] == "significant-incident-notification" }
c1951 if { c1948; c1949; c1950 }
c1952 if { c1802 }
c1952 if { c1807 }
c1952 if { c1812 }
c1952 if { c1817 }
c1952 if { c1821 }
c1952 if { c1825 }
c1952 if { c1829 }
c1952 if { c1833 }
c1952 if { c1838 }
c1952 if { c1842 }
c1952 if { c1846 }
c1952 if { c1851 }
c1952 if { c1856 }
c1952 if { c1860 }
c1952 if { c1865 }
c1952 if { c1869 }
c1952 if { c1873 }
c1952 if { c1876 }
c1952 if { c1879 }
c1952 if { c1883 }
c1952 if { c1887 }
c1952 if { c1890 }
c1952 if { c1894 }
c1952 if { c1898 }
c1952 if { c1902 }
c1952 if { c1906 }
c1952 if { c1910 }
c1952 if { c1915 }
c1952 if { c1920 }
c1952 if { c1926 }
c1952 if { c1930 }
c1952 if { c1935 }
c1952 if { c1940 }
c1952 if { c1943 }
c1952 if { c1947 }
c1952 if { c1951 }
c1953 if { not c1952 }
c1954 if { c1798; c1953 }
rule_30 if { c1954 }
c1955 if { input["role"] == "hr-manager" }
c1956 if { input["action"] == "write" }
c1957 if { input["record_type"] == "leave-request" }
c1958 if { c1955; c1956; c1957 }
c1959 if { input["action"] == "erase" }
c1960 if { input["record_type"] == "transaction-record" }
c1961 if { input["contains_pii"] == "true" }
c1962 if { c1959; c1960; c1961 }
c1963 if { input["action"] == "erase" }
c1964 if { input["record_type"] == "cdd-record" }
c1965 if { input["contains_pii"] == "true" }
c1966 if { input["legal_hold"] == "false" }
c1967 if { c1963; c1964; c1965; c1966 }
c1968 if { input["role"] == "data-subject" }
c1969 if { input["action"] == "read" }
c1970 if { input["record_type"] == "customer-file" }
c1971 if { input["contains_pii"] == "true" }
c1972 if { c1968; c1969; c1970; c1971 }
c1973 if { input["role"] == "data-subject" }
c1974 if { input["action"] == "read" }
c1975 if { input["record_type"] == "kyc-file" }
c1976 if { input["str_flag"] == "false" }
c1977 if { c1973; c1974; c1975; c1976 }
c1978 if { input["action"] == "log" }
c1979 if { input["contains_pii"] == "true" }
c1980 if { input["documented_purpose"] == "false" }
c1981 if { c1978; c1979; c1980 }
c1982 if { input["action"] == "purge" }
c1983 if { input["contains_pii"] == "true" }
c1984 if { input["retention_age_years"] > 2 }
c1985 if { c1982; c1983; c1984 }
c1986 if { input["action"] == "transmit" }
c1987 if { input["contains_pii"] == "true" }
c1988 if { input["legal_basis"] == "false" }
c1989 if { c1986; c1987; c1988 }
c1990 if { input["action"] == "erase" }
c1991 if { input["record_type"] == "trade-communication" }
c1992 if { input["contains_pii"] == "true" }
c1993 if { c1990; c1991; c1992 }
c1994 if { input["action"] == "erase" }
c1995 if { input["record_type"] == "order-record" }
c1996 if { input["contains_pii"] == "true" }
c1997 if { input["legal_hold"] == "false" }
c1998 if { c1994; c1995; c1996; c1997 }
c1999 if { input["action"] == "erase" }
c2000 if { input["record_type"] == "transaction-record" }
c2001 if { input["retention_age_years"] < 5 }
c2002 if { c1999; c2000; c2001 }
c2003 if { input["action"] == "erase" }
c2004 if { input["record_type"] == "cdd-record" }
c2005 if { input["legal_hold"] == "true" }
c2006 if { c2003; c2004; c2005 }
c2007 if { input["role"] == "data-subject" }
c2008 if { input["action"] == "read" }
c2009 if { input["record_type"] == "customer-file" }
c2010 if { input["str_flag"] == "true" }
c2011 if { c2007; c2008; c2009; c2010 }
c2012 if { input["role"] == "data-subject" }
c2013 if { input["action"] == "read" }
c2014 if { input["record_type"] == "kyc-file" }
c2015 if { input["str_flag"] == "true" }
c2016 if { c2012; c2013; c2014; c2015 }
c2017 if { input["role"] == "investigator" }
c2018 if { input["action"] == "display-full-pan" }
c2019 if { input["record_type"] == "cardholder-data" }
c2020 if { c2017; c2018; c2019 }
c2021 if { input["role"] == "investigator" }
c2022 if { input["action"] == "display-full-pan" }
c2023 if { input["record_type"] == "payment-card-record" }
c2024 if { input["legitimate_need"] == "true" }
c2025 if { c2021; c2022; c2023; c2024 }
c2026 if { input["action"] == "force-password-change" }
c2027 if { input["record_type"] == "credential" }
c2028 if { input["password_age_days"] > 90 }
c2029 if { c2026; c2027; c2028 }
c2030 if { input["action"] == "force-password-change" }
c2031 if { input["record_type"] == "svc-credential" }
c2032 if { input["sole_factor"] == "true" }
c2033 if { c2030; c2031; c2032 }
c2034 if { input["action"] == "log" }
c2035 if { input["record_type"] == "chd-access-event" }
c2036 if { c2034; c2035 }
c2037 if { input["action"] == "display-full-pan" }
c2038 if { input["record_type"] == "cardholder-data" }
c2039 if { c2037; c2038 }
c2040 if { input["action"] == "display-full-pan" }
c2041 if { input["record_type"] == "payment-card-record" }
c2042 if { input["legitimate_need"] == "false" }
c2043 if { c2040; c2041; c2042 }
c2044 if { input["action"] == "purge" }
c2045 if { input["record_type"] == "audit-workpaper" }
c2046 if { input["retention_age_years"] < 7 }
c2047 if { c2044; c2045; c2046 }
c2048 if { input["action"] == "transmit" }
c2049 if { input["record_type"] == "incident-report" }
c2050 if { c2048; c2049 }
c2051 if { input["action"] == "transmit" }
c2052 if { input["record_type"] == "major-incident-report" }
c2053 if { input["legal_basis"] == "true" }
c2054 if { c2051; c2052; c2053 }
c2055 if { input["action"] == "erase" }
c2056 if { input["record_type"] == "trade-communication" }
c2057 if { input["retention_age_years"] < 5 }
c2058 if { c2055; c2056; c2057 }
c2059 if { input["action"] == "erase" }
c2060 if { input["record_type"] == "order-record" }
c2061 if { input["legal_hold"] == "true" }
c2062 if { c2059; c2060; c2061 }
c2063 if { input["role"] == "compliance-officer" }
c2064 if { input["action"] == "read" }
c2065 if { input["record_type"] == "trade-communication" }
c2066 if { c2063; c2064; c2065 }
c2067 if { input["action"] == "initiate-payment" }
c2068 if { input["record_type"] == "payment-order" }
c2069 if { input["sole_factor"] == "true" }
c2070 if { c2067; c2068; c2069 }
c2071 if { input["action"] == "initiate-payment" }
c2072 if { input["record_type"] == "low-value-payment" }
c2073 if { input["sole_factor"] == "true" }
c2074 if { input["sca_exemption"] == "false" }
c2075 if { c2071; c2072; c2073; c2074 }
c2076 if { input["role"] == "tpp" }
c2077 if { input["action"] == "read" }
c2078 if { input["record_type"] == "account-data" }
c2079 if { input["legal_basis"] == "true" }
c2080 if { c2076; c2077; c2078; c2079 }
c2081 if { input["role"] == "tpp" }
c2082 if { input["action"] == "read" }
c2083 if { input["record_type"] == "payment-account" }
c2084 if { input["legal_basis"] == "true" }
c2085 if { input["qwac_valid"] == "true" }
c2086 if { c2081; c2082; c2083; c2084; c2085 }
c2087 if { input["role"] == "account-holder" }
c2088 if { input["action"] == "read" }
c2089 if { input["record_type"] == "payment-account" }
c2090 if { c2087; c2088; c2089 }
c2091 if { input["role"] == "tpp" }
c2092 if { input["action"] == "read" }
c2093 if { input["record_type"] == "account-data" }
c2094 if { input["qwac_valid"] == "false" }
c2095 if { c2091; c2092; c2093; c2094 }
c2096 if { input["role"] == "tpp" }
c2097 if { input["action"] == "read" }
c2098 if { input["record_type"] == "payment-account" }
c2099 if { input["qwac_valid"] == "false" }
c2100 if { c2096; c2097; c2098; c2099 }
c2101 if { input["action"] == "transmit" }
c2102 if { input["record_type"] == "significant-incident-notification" }
c2103 if { c2101; c2102 }
c2104 if { input["action"] == "transmit" }
c2105 if { input["record_type"] == "early-warning" }
c2106 if { input["legal_basis"] == "true" }
c2107 if { c2104; c2105; c2106 }
c2108 if { input["role"] == "ciso" }
c2109 if { input["action"] == "read" }
c2110 if { input["record_type"] == "significant-incident-notification" }
c2111 if { c2108; c2109; c2110 }
c2112 if { c1962 }
c2112 if { c1967 }
c2112 if { c1972 }
c2112 if { c1977 }
c2112 if { c1981 }
c2112 if { c1985 }
c2112 if { c1989 }
c2112 if { c1993 }
c2112 if { c1998 }
c2112 if { c2002 }
c2112 if { c2006 }
c2112 if { c2011 }
c2112 if { c2016 }
c2112 if { c2020 }
c2112 if { c2025 }
c2112 if { c2029 }
c2112 if { c2033 }
c2112 if { c2036 }
c2112 if { c2039 }
c2112 if { c2043 }
c2112 if { c2047 }
c2112 if { c2050 }
c2112 if { c2054 }
c2112 if { c2058 }
c2112 if { c2062 }
c2112 if { c2066 }
c2112 if { c2070 }
c2112 if { c2075 }
c2112 if { c2080 }
c2112 if { c2086 }
c2112 if { c2090 }
c2112 if { c2095 }
c2112 if { c2100 }
c2112 if { c2103 }
c2112 if { c2107 }
c2112 if { c2111 }
c2113 if { not c2112 }
c2114 if { c1958; c2113 }
rule_31 if { c2114 }
c2115 if { input["action"] == "erase" }
c2116 if { input["record_type"] == "trade-communication" }
c2117 if { input["retention_age_years"] < 5 }
c2118 if { c2115; c2116; c2117 }
rule_32 if { c2118 }
c2119 if { input["action"] == "erase" }
c2120 if { input["record_type"] == "order-record" }
c2121 if { input["legal_hold"] == "true" }
c2122 if { c2119; c2120; c2121 }
rule_33 if { c2122 }
c2123 if { input["role"] == "compliance-officer" }
c2124 if { input["action"] == "read" }
c2125 if { input["record_type"] == "trade-communication" }
c2126 if { c2123; c2124; c2125 }
rule_34 if { c2126 }
c2127 if { input["action"] == "initiate-payment" }
c2128 if { input["record_type"] == "payment-order" }
c2129 if { input["sole_factor"] == "true" }
c2130 if { c2127; c2128; c2129 }
c2131 if { input["role"] == "tpp" }
c2132 if { input["action"] == "read" }
c2133 if { input["record_type"] == "account-data" }
c2134 if { input["qwac_valid"] == "false" }
c2135 if { c2131; c2132; c2133; c2134 }
c2136 if { input["role"] == "tpp" }
c2137 if { input["action"] == "read" }
c2138 if { input["record_type"] == "payment-account" }
c2139 if { input["qwac_valid"] == "false" }
c2140 if { c2136; c2137; c2138; c2139 }
c2141 if { c2135 }
c2141 if { c2140 }
c2142 if { not c2141 }
c2143 if { c2130; c2142 }
rule_35 if { c2143 }
c2144 if { input["action"] == "initiate-payment" }
c2145 if { input["record_type"] == "low-value-payment" }
c2146 if { input["sole_factor"] == "true" }
c2147 if { input["sca_exemption"] == "false" }
c2148 if { c2144; c2145; c2146; c2147 }
c2149 if { input["role"] == "tpp" }
c2150 if { input["action"] == "read" }
c2151 if { input["record_type"] == "account-data" }
c2152 if { input["qwac_valid"] == "false" }
c2153 if { c2149; c2150; c2151; c2152 }
c2154 if { input["role"] == "tpp" }
c2155 if { input["action"] == "read" }
c2156 if { input["record_type"] == "payment-account" }
c2157 if { input["qwac_valid"] == "false" }
c2158 if { c2154; c2155; c2156; c2157 }
c2159 if { c2153 }
c2159 if { c2158 }
c2160 if { not c2159 }
c2161 if { c2148; c2160 }
rule_36 if { c2161 }
c2162 if { input["role"] == "tpp" }
c2163 if { input["action"] == "read" }
c2164 if { input["record_type"] == "account-data" }
c2165 if { input["legal_basis"] == "true" }
c2166 if { c2162; c2163; c2164; c2165 }
c2167 if { input["role"] == "tpp" }
c2168 if { input["action"] == "read" }
c2169 if { input["record_type"] == "account-data" }
c2170 if { input["qwac_valid"] == "false" }
c2171 if { c2167; c2168; c2169; c2170 }
c2172 if { input["role"] == "tpp" }
c2173 if { input["action"] == "read" }
c2174 if { input["record_type"] == "payment-account" }
c2175 if { input["qwac_valid"] == "false" }
c2176 if { c2172; c2173; c2174; c2175 }
c2177 if { c2171 }
c2177 if { c2176 }
c2178 if { not c2177 }
c2179 if { c2166; c2178 }
rule_37 if { c2179 }
c2180 if { input["role"] == "tpp" }
c2181 if { input["action"] == "read" }
c2182 if { input["record_type"] == "payment-account" }
c2183 if { input["legal_basis"] == "true" }
c2184 if { input["qwac_valid"] == "true" }
c2185 if { c2180; c2181; c2182; c2183; c2184 }
c2186 if { input["role"] == "tpp" }
c2187 if { input["action"] == "read" }
c2188 if { input["record_type"] == "account-data" }
c2189 if { input["qwac_valid"] == "false" }
c2190 if { c2186; c2187; c2188; c2189 }
c2191 if { input["role"] == "tpp" }
c2192 if { input["action"] == "read" }
c2193 if { input["record_type"] == "payment-account" }
c2194 if { input["qwac_valid"] == "false" }
c2195 if { c2191; c2192; c2193; c2194 }
c2196 if { c2190 }
c2196 if { c2195 }
c2197 if { not c2196 }
c2198 if { c2185; c2197 }
rule_38 if { c2198 }
c2199 if { input["role"] == "account-holder" }
c2200 if { input["action"] == "read" }
c2201 if { input["record_type"] == "payment-account" }
c2202 if { c2199; c2200; c2201 }
c2203 if { input["role"] == "tpp" }
c2204 if { input["action"] == "read" }
c2205 if { input["record_type"] == "account-data" }
c2206 if { input["qwac_valid"] == "false" }
c2207 if { c2203; c2204; c2205; c2206 }
c2208 if { input["role"] == "tpp" }
c2209 if { input["action"] == "read" }
c2210 if { input["record_type"] == "payment-account" }
c2211 if { input["qwac_valid"] == "false" }
c2212 if { c2208; c2209; c2210; c2211 }
c2213 if { c2207 }
c2213 if { c2212 }
c2214 if { not c2213 }
c2215 if { c2202; c2214 }
rule_39 if { c2215 }
c2216 if { input["role"] == "tpp" }
c2217 if { input["action"] == "read" }
c2218 if { input["record_type"] == "account-data" }
c2219 if { input["qwac_valid"] == "false" }
c2220 if { c2216; c2217; c2218; c2219 }
rule_40 if { c2220 }
c2221 if { input["role"] == "tpp" }
c2222 if { input["action"] == "read" }
c2223 if { input["record_type"] == "payment-account" }
c2224 if { input["qwac_valid"] == "false" }
c2225 if { c2221; c2222; c2223; c2224 }
rule_41 if { c2225 }
c2226 if { input["action"] == "erase" }
c2227 if { input["record_type"] == "wire-transfer-record" }
c2228 if { input["retention_age_years"] < 5 }
c2229 if { c2226; c2227; c2228 }
rule_42 if { c2229 }
c2230 if { input["action"] == "erase" }
c2231 if { input["record_type"] == "consumer-account-record" }
c2232 if { input["legal_hold"] == "true" }
c2233 if { c2230; c2231; c2232 }
rule_43 if { c2233 }
c2234 if { input["role"] == "investigator" }
c2235 if { input["action"] == "read" }
c2236 if { input["record_type"] == "wire-transfer-record" }
c2237 if { c2234; c2235; c2236 }
rule_44 if { c2237 }
c2238 if { input["action"] == "erase" }
c2239 if { input["record_type"] == "wire-transfer-record" }
c2240 if { input["contains_pii"] == "true" }
c2241 if { c2238; c2239; c2240 }
c2242 if { input["action"] == "erase" }
c2243 if { input["record_type"] == "wire-transfer-record" }
c2244 if { input["retention_age_years"] < 5 }
c2245 if { c2242; c2243; c2244 }
c2246 if { input["action"] == "erase" }
c2247 if { input["record_type"] == "consumer-account-record" }
c2248 if { input["legal_hold"] == "true" }
c2249 if { c2246; c2247; c2248 }
c2250 if { input["role"] == "investigator" }
c2251 if { input["action"] == "read" }
c2252 if { input["record_type"] == "wire-transfer-record" }
c2253 if { c2250; c2251; c2252 }
c2254 if { c2245 }
c2254 if { c2249 }
c2254 if { c2253 }
c2255 if { not c2254 }
c2256 if { c2241; c2255 }
rule_45 if { c2256 }
c2257 if { input["action"] == "erase" }
c2258 if { input["record_type"] == "consumer-account-record" }
c2259 if { input["contains_pii"] == "true" }
c2260 if { input["legal_hold"] == "false" }
c2261 if { c2257; c2258; c2259; c2260 }
c2262 if { input["action"] == "erase" }
c2263 if { input["record_type"] == "wire-transfer-record" }
c2264 if { input["retention_age_years"] < 5 }
c2265 if { c2262; c2263; c2264 }
c2266 if { input["action"] == "erase" }
c2267 if { input["record_type"] == "consumer-account-record" }
c2268 if { input["legal_hold"] == "true" }
c2269 if { c2266; c2267; c2268 }
c2270 if { input["role"] == "investigator" }
c2271 if { input["action"] == "read" }
c2272 if { input["record_type"] == "wire-transfer-record" }
c2273 if { c2270; c2271; c2272 }
c2274 if { c2265 }
c2274 if { c2269 }
c2274 if { c2273 }
c2275 if { not c2274 }
c2276 if { c2261; c2275 }
rule_46 if { c2276 }
c2277 if { input["role"] == "data-subject" }
c2278 if { input["action"] == "read" }
c2279 if { input["record_type"] == "consumer-account-record" }
c2280 if { c2277; c2278; c2279 }
c2281 if { input["action"] == "erase" }
c2282 if { input["record_type"] == "wire-transfer-record" }
c2283 if { input["retention_age_years"] < 5 }
c2284 if { c2281; c2282; c2283 }
c2285 if { input["action"] == "erase" }
c2286 if { input["record_type"] == "consumer-account-record" }
c2287 if { input["legal_hold"] == "true" }
c2288 if { c2285; c2286; c2287 }
c2289 if { input["role"] == "investigator" }
c2290 if { input["action"] == "read" }
c2291 if { input["record_type"] == "wire-transfer-record" }
c2292 if { c2289; c2290; c2291 }
c2293 if { c2284 }
c2293 if { c2288 }
c2293 if { c2292 }
c2294 if { not c2293 }
c2295 if { c2280; c2294 }
rule_47 if { c2295 }
c2296 if { input["action"] == "log" }
c2297 if { input["record_type"] == "admin-activity" }
c2298 if { c2296; c2297 }
c2299 if { input["action"] == "erase" }
c2300 if { input["record_type"] == "transaction-record" }
c2301 if { input["contains_pii"] == "true" }
c2302 if { c2299; c2300; c2301 }
c2303 if { input["action"] == "erase" }
c2304 if { input["record_type"] == "cdd-record" }
c2305 if { input["contains_pii"] == "true" }
c2306 if { input["legal_hold"] == "false" }
c2307 if { c2303; c2304; c2305; c2306 }
c2308 if { input["role"] == "data-subject" }
c2309 if { input["action"] == "read" }
c2310 if { input["record_type"] == "customer-file" }
c2311 if { input["contains_pii"] == "true" }
c2312 if { c2308; c2309; c2310; c2311 }
c2313 if { input["role"] == "data-subject" }
c2314 if { input["action"] == "read" }
c2315 if { input["record_type"] == "kyc-file" }
c2316 if { input["str_flag"] == "false" }
c2317 if { c2313; c2314; c2315; c2316 }
c2318 if { input["action"] == "log" }
c2319 if { input["contains_pii"] == "true" }
c2320 if { input["documented_purpose"] == "false" }
c2321 if { c2318; c2319; c2320 }
c2322 if { input["action"] == "purge" }
c2323 if { input["contains_pii"] == "true" }
c2324 if { input["retention_age_years"] > 2 }
c2325 if { c2322; c2323; c2324 }
c2326 if { input["action"] == "transmit" }
c2327 if { input["contains_pii"] == "true" }
c2328 if { input["legal_basis"] == "false" }
c2329 if { c2326; c2327; c2328 }
c2330 if { input["action"] == "erase" }
c2331 if { input["record_type"] == "trade-communication" }
c2332 if { input["contains_pii"] == "true" }
c2333 if { c2330; c2331; c2332 }
c2334 if { input["action"] == "erase" }
c2335 if { input["record_type"] == "order-record" }
c2336 if { input["contains_pii"] == "true" }
c2337 if { input["legal_hold"] == "false" }
c2338 if { c2334; c2335; c2336; c2337 }
c2339 if { input["action"] == "erase" }
c2340 if { input["record_type"] == "transaction-record" }
c2341 if { input["retention_age_years"] < 5 }
c2342 if { c2339; c2340; c2341 }
c2343 if { input["action"] == "erase" }
c2344 if { input["record_type"] == "cdd-record" }
c2345 if { input["legal_hold"] == "true" }
c2346 if { c2343; c2344; c2345 }
c2347 if { input["role"] == "data-subject" }
c2348 if { input["action"] == "read" }
c2349 if { input["record_type"] == "customer-file" }
c2350 if { input["str_flag"] == "true" }
c2351 if { c2347; c2348; c2349; c2350 }
c2352 if { input["role"] == "data-subject" }
c2353 if { input["action"] == "read" }
c2354 if { input["record_type"] == "kyc-file" }
c2355 if { input["str_flag"] == "true" }
c2356 if { c2352; c2353; c2354; c2355 }
c2357 if { input["role"] == "investigator" }
c2358 if { input["action"] == "display-full-pan" }
c2359 if { input["record_type"] == "cardholder-data" }
c2360 if { c2357; c2358; c2359 }
c2361 if { input["role"] == "investigator" }
c2362 if { input["action"] == "display-full-pan" }
c2363 if { input["record_type"] == "payment-card-record" }
c2364 if { input["legitimate_need"] == "true" }
c2365 if { c2361; c2362; c2363; c2364 }
c2366 if { input["action"] == "force-password-change" }
c2367 if { input["record_type"] == "credential" }
c2368 if { input["password_age_days"] > 90 }
c2369 if { c2366; c2367; c2368 }
c2370 if { input["action"] == "force-password-change" }
c2371 if { input["record_type"] == "svc-credential" }
c2372 if { input["sole_factor"] == "true" }
c2373 if { c2370; c2371; c2372 }
c2374 if { input["action"] == "log" }
c2375 if { input["record_type"] == "chd-access-event" }
c2376 if { c2374; c2375 }
c2377 if { input["action"] == "display-full-pan" }
c2378 if { input["record_type"] == "cardholder-data" }
c2379 if { c2377; c2378 }
c2380 if { input["action"] == "display-full-pan" }
c2381 if { input["record_type"] == "payment-card-record" }
c2382 if { input["legitimate_need"] == "false" }
c2383 if { c2380; c2381; c2382 }
c2384 if { input["action"] == "purge" }
c2385 if { input["record_type"] == "audit-workpaper" }
c2386 if { input["retention_age_years"] < 7 }
c2387 if { c2384; c2385; c2386 }
c2388 if { input["action"] == "transmit" }
c2389 if { input["record_type"] == "incident-report" }
c2390 if { c2388; c2389 }
c2391 if { input["action"] == "transmit" }
c2392 if { input["record_type"] == "major-incident-report" }
c2393 if { input["legal_basis"] == "true" }
c2394 if { c2391; c2392; c2393 }
c2395 if { input["action"] == "erase" }
c2396 if { input["record_type"] == "trade-communication" }
c2397 if { input["retention_age_years"] < 5 }
c2398 if { c2395; c2396; c2397 }
c2399 if { input["action"] == "erase" }
c2400 if { input["record_type"] == "order-record" }
c2401 if { input["legal_hold"] == "true" }
c2402 if { c2399; c2400; c2401 }
c2403 if { input["role"] == "compliance-officer" }
c2404 if { input["action"] == "read" }
c2405 if { input["record_type"] == "trade-communication" }
c2406 if { c2403; c2404; c2405 }
c2407 if { input["action"] == "transmit" }
c2408 if { input["record_type"] == "significant-incident-notification" }
c2409 if { c2407; c2408 }
c2410 if { input["action"] == "transmit" }
c2411 if { input["record_type"] == "early-warning" }
c2412 if { input["legal_basis"] == "true" }
c2413 if { c2410; c2411; c2412 }
c2414 if { input["role"] == "ciso" }
c2415 if { input["action"] == "read" }
c2416 if { input["record_type"] == "significant-incident-notification" }
c2417 if { c2414; c2415; c2416 }
c2418 if { c2302 }
c2418 if { c2307 }
c2418 if { c2312 }
c2418 if { c2317 }
c2418 if { c2321 }
c2418 if { c2325 }
c2418 if { c2329 }
c2418 if { c2333 }
c2418 if { c2338 }
c2418 if { c2342 }
c2418 if { c2346 }
c2418 if { c2351 }
c2418 if { c2356 }
c2418 if { c2360 }
c2418 if { c2365 }
c2418 if { c2369 }
c2418 if { c2373 }
c2418 if { c2376 }
c2418 if { c2379 }
c2418 if { c2383 }
c2418 if { c2387 }
c2418 if { c2390 }
c2418 if { c2394 }
c2418 if { c2398 }
c2418 if { c2402 }
c2418 if { c2406 }
c2418 if { c2409 }
c2418 if { c2413 }
c2418 if { c2417 }
c2419 if { not c2418 }
c2420 if { c2298; c2419 }
rule_48 if { c2420 }
c2421 if { input["action"] == "log" }
c2422 if { input["record_type"] == "security-event" }
c2423 if { input["documented_purpose"] == "true" }
c2424 if { c2421; c2422; c2423 }
c2425 if { input["action"] == "erase" }
c2426 if { input["record_type"] == "transaction-record" }
c2427 if { input["contains_pii"] == "true" }
c2428 if { c2425; c2426; c2427 }
c2429 if { input["action"] == "erase" }
c2430 if { input["record_type"] == "cdd-record" }
c2431 if { input["contains_pii"] == "true" }
c2432 if { input["legal_hold"] == "false" }
c2433 if { c2429; c2430; c2431; c2432 }
c2434 if { input["role"] == "data-subject" }
c2435 if { input["action"] == "read" }
c2436 if { input["record_type"] == "customer-file" }
c2437 if { input["contains_pii"] == "true" }
c2438 if { c2434; c2435; c2436; c2437 }
c2439 if { input["role"] == "data-subject" }
c2440 if { input["action"] == "read" }
c2441 if { input["record_type"] == "kyc-file" }
c2442 if { input["str_flag"] == "false" }
c2443 if { c2439; c2440; c2441; c2442 }
c2444 if { input["action"] == "log" }
c2445 if { input["contains_pii"] == "true" }
c2446 if { input["documented_purpose"] == "false" }
c2447 if { c2444; c2445; c2446 }
c2448 if { input["action"] == "purge" }
c2449 if { input["contains_pii"] == "true" }
c2450 if { input["retention_age_years"] > 2 }
c2451 if { c2448; c2449; c2450 }
c2452 if { input["action"] == "transmit" }
c2453 if { input["contains_pii"] == "true" }
c2454 if { input["legal_basis"] == "false" }
c2455 if { c2452; c2453; c2454 }
c2456 if { input["action"] == "erase" }
c2457 if { input["record_type"] == "trade-communication" }
c2458 if { input["contains_pii"] == "true" }
c2459 if { c2456; c2457; c2458 }
c2460 if { input["action"] == "erase" }
c2461 if { input["record_type"] == "order-record" }
c2462 if { input["contains_pii"] == "true" }
c2463 if { input["legal_hold"] == "false" }
c2464 if { c2460; c2461; c2462; c2463 }
c2465 if { input["action"] == "erase" }
c2466 if { input["record_type"] == "transaction-record" }
c2467 if { input["retention_age_years"] < 5 }
c2468 if { c2465; c2466; c2467 }
c2469 if { input["action"] == "erase" }
c2470 if { input["record_type"] == "cdd-record" }
c2471 if { input["legal_hold"] == "true" }
c2472 if { c2469; c2470; c2471 }
c2473 if { input["role"] == "data-subject" }
c2474 if { input["action"] == "read" }
c2475 if { input["record_type"] == "customer-file" }
c2476 if { input["str_flag"] == "true" }
c2477 if { c2473; c2474; c2475; c2476 }
c2478 if { input["role"] == "data-subject" }
c2479 if { input["action"] == "read" }
c2480 if { input["record_type"] == "kyc-file" }
c2481 if { input["str_flag"] == "true" }
c2482 if { c2478; c2479; c2480; c2481 }
c2483 if { input["role"] == "investigator" }
c2484 if { input["action"] == "display-full-pan" }
c2485 if { input["record_type"] == "cardholder-data" }
c2486 if { c2483; c2484; c2485 }
c2487 if { input["role"] == "investigator" }
c2488 if { input["action"] == "display-full-pan" }
c2489 if { input["record_type"] == "payment-card-record" }
c2490 if { input["legitimate_need"] == "true" }
c2491 if { c2487; c2488; c2489; c2490 }
c2492 if { input["action"] == "force-password-change" }
c2493 if { input["record_type"] == "credential" }
c2494 if { input["password_age_days"] > 90 }
c2495 if { c2492; c2493; c2494 }
c2496 if { input["action"] == "force-password-change" }
c2497 if { input["record_type"] == "svc-credential" }
c2498 if { input["sole_factor"] == "true" }
c2499 if { c2496; c2497; c2498 }
c2500 if { input["action"] == "log" }
c2501 if { input["record_type"] == "chd-access-event" }
c2502 if { c2500; c2501 }
c2503 if { input["action"] == "display-full-pan" }
c2504 if { input["record_type"] == "cardholder-data" }
c2505 if { c2503; c2504 }
c2506 if { input["action"] == "display-full-pan" }
c2507 if { input["record_type"] == "payment-card-record" }
c2508 if { input["legitimate_need"] == "false" }
c2509 if { c2506; c2507; c2508 }
c2510 if { input["action"] == "purge" }
c2511 if { input["record_type"] == "audit-workpaper" }
c2512 if { input["retention_age_years"] < 7 }
c2513 if { c2510; c2511; c2512 }
c2514 if { input["action"] == "transmit" }
c2515 if { input["record_type"] == "incident-report" }
c2516 if { c2514; c2515 }
c2517 if { input["action"] == "transmit" }
c2518 if { input["record_type"] == "major-incident-report" }
c2519 if { input["legal_basis"] == "true" }
c2520 if { c2517; c2518; c2519 }
c2521 if { input["action"] == "erase" }
c2522 if { input["record_type"] == "trade-communication" }
c2523 if { input["retention_age_years"] < 5 }
c2524 if { c2521; c2522; c2523 }
c2525 if { input["action"] == "erase" }
c2526 if { input["record_type"] == "order-record" }
c2527 if { input["legal_hold"] == "true" }
c2528 if { c2525; c2526; c2527 }
c2529 if { input["role"] == "compliance-officer" }
c2530 if { input["action"] == "read" }
c2531 if { input["record_type"] == "trade-communication" }
c2532 if { c2529; c2530; c2531 }
c2533 if { input["action"] == "transmit" }
c2534 if { input["record_type"] == "significant-incident-notification" }
c2535 if { c2533; c2534 }
c2536 if { input["action"] == "transmit" }
c2537 if { input["record_type"] == "early-warning" }
c2538 if { input["legal_basis"] == "true" }
c2539 if { c2536; c2537; c2538 }
c2540 if { input["role"] == "ciso" }
c2541 if { input["action"] == "read" }
c2542 if { input["record_type"] == "significant-incident-notification" }
c2543 if { c2540; c2541; c2542 }
c2544 if { c2428 }
c2544 if { c2433 }
c2544 if { c2438 }
c2544 if { c2443 }
c2544 if { c2447 }
c2544 if { c2451 }
c2544 if { c2455 }
c2544 if { c2459 }
c2544 if { c2464 }
c2544 if { c2468 }
c2544 if { c2472 }
c2544 if { c2477 }
c2544 if { c2482 }
c2544 if { c2486 }
c2544 if { c2491 }
c2544 if { c2495 }
c2544 if { c2499 }
c2544 if { c2502 }
c2544 if { c2505 }
c2544 if { c2509 }
c2544 if { c2513 }
c2544 if { c2516 }
c2544 if { c2520 }
c2544 if { c2524 }
c2544 if { c2528 }
c2544 if { c2532 }
c2544 if { c2535 }
c2544 if { c2539 }
c2544 if { c2543 }
c2545 if { not c2544 }
c2546 if { c2424; c2545 }
rule_49 if { c2546 }
c2547 if { input["role"] == "guest" }
c2548 if { input["action"] == "read" }
c2549 if { input["record_type"] == "admin-activity" }
c2550 if { c2547; c2548; c2549 }
c2551 if { input["action"] == "erase" }
c2552 if { input["record_type"] == "transaction-record" }
c2553 if { input["contains_pii"] == "true" }
c2554 if { c2551; c2552; c2553 }
c2555 if { input["action"] == "erase" }
c2556 if { input["record_type"] == "cdd-record" }
c2557 if { input["contains_pii"] == "true" }
c2558 if { input["legal_hold"] == "false" }
c2559 if { c2555; c2556; c2557; c2558 }
c2560 if { input["role"] == "data-subject" }
c2561 if { input["action"] == "read" }
c2562 if { input["record_type"] == "customer-file" }
c2563 if { input["contains_pii"] == "true" }
c2564 if { c2560; c2561; c2562; c2563 }
c2565 if { input["role"] == "data-subject" }
c2566 if { input["action"] == "read" }
c2567 if { input["record_type"] == "kyc-file" }
c2568 if { input["str_flag"] == "false" }
c2569 if { c2565; c2566; c2567; c2568 }
c2570 if { input["action"] == "log" }
c2571 if { input["contains_pii"] == "true" }
c2572 if { input["documented_purpose"] == "false" }
c2573 if { c2570; c2571; c2572 }
c2574 if { input["action"] == "purge" }
c2575 if { input["contains_pii"] == "true" }
c2576 if { input["retention_age_years"] > 2 }
c2577 if { c2574; c2575; c2576 }
c2578 if { input["action"] == "transmit" }
c2579 if { input["contains_pii"] == "true" }
c2580 if { input["legal_basis"] == "false" }
c2581 if { c2578; c2579; c2580 }
c2582 if { input["action"] == "erase" }
c2583 if { input["record_type"] == "trade-communication" }
c2584 if { input["contains_pii"] == "true" }
c2585 if { c2582; c2583; c2584 }
c2586 if { input["action"] == "erase" }
c2587 if { input["record_type"] == "order-record" }
c2588 if { input["contains_pii"] == "true" }
c2589 if { input["legal_hold"] == "false" }
c2590 if { c2586; c2587; c2588; c2589 }
c2591 if { input["action"] == "erase" }
c2592 if { input["record_type"] == "transaction-record" }
c2593 if { input["retention_age_years"] < 5 }
c2594 if { c2591; c2592; c2593 }
c2595 if { input["action"] == "erase" }
c2596 if { input["record_type"] == "cdd-record" }
c2597 if { input["legal_hold"] == "true" }
c2598 if { c2595; c2596; c2597 }
c2599 if { input["role"] == "data-subject" }
c2600 if { input["action"] == "read" }
c2601 if { input["record_type"] == "customer-file" }
c2602 if { input["str_flag"] == "true" }
c2603 if { c2599; c2600; c2601; c2602 }
c2604 if { input["role"] == "data-subject" }
c2605 if { input["action"] == "read" }
c2606 if { input["record_type"] == "kyc-file" }
c2607 if { input["str_flag"] == "true" }
c2608 if { c2604; c2605; c2606; c2607 }
c2609 if { input["role"] == "investigator" }
c2610 if { input["action"] == "display-full-pan" }
c2611 if { input["record_type"] == "cardholder-data" }
c2612 if { c2609; c2610; c2611 }
c2613 if { input["role"] == "investigator" }
c2614 if { input["action"] == "display-full-pan" }
c2615 if { input["record_type"] == "payment-card-record" }
c2616 if { input["legitimate_need"] == "true" }
c2617 if { c2613; c2614; c2615; c2616 }
c2618 if { input["action"] == "force-password-change" }
c2619 if { input["record_type"] == "credential" }
c2620 if { input["password_age_days"] > 90 }
c2621 if { c2618; c2619; c2620 }
c2622 if { input["action"] == "force-password-change" }
c2623 if { input["record_type"] == "svc-credential" }
c2624 if { input["sole_factor"] == "true" }
c2625 if { c2622; c2623; c2624 }
c2626 if { input["action"] == "log" }
c2627 if { input["record_type"] == "chd-access-event" }
c2628 if { c2626; c2627 }
c2629 if { input["action"] == "display-full-pan" }
c2630 if { input["record_type"] == "cardholder-data" }
c2631 if { c2629; c2630 }
c2632 if { input["action"] == "display-full-pan" }
c2633 if { input["record_type"] == "payment-card-record" }
c2634 if { input["legitimate_need"] == "false" }
c2635 if { c2632; c2633; c2634 }
c2636 if { input["action"] == "purge" }
c2637 if { input["record_type"] == "audit-workpaper" }
c2638 if { input["retention_age_years"] < 7 }
c2639 if { c2636; c2637; c2638 }
c2640 if { input["action"] == "transmit" }
c2641 if { input["record_type"] == "incident-report" }
c2642 if { c2640; c2641 }
c2643 if { input["action"] == "transmit" }
c2644 if { input["record_type"] == "major-incident-report" }
c2645 if { input["legal_basis"] == "true" }
c2646 if { c2643; c2644; c2645 }
c2647 if { input["action"] == "erase" }
c2648 if { input["record_type"] == "trade-communication" }
c2649 if { input["retention_age_years"] < 5 }
c2650 if { c2647; c2648; c2649 }
c2651 if { input["action"] == "erase" }
c2652 if { input["record_type"] == "order-record" }
c2653 if { input["legal_hold"] == "true" }
c2654 if { c2651; c2652; c2653 }
c2655 if { input["role"] == "compliance-officer" }
c2656 if { input["action"] == "read" }
c2657 if { input["record_type"] == "trade-communication" }
c2658 if { c2655; c2656; c2657 }
c2659 if { input["action"] == "transmit" }
c2660 if { input["record_type"] == "significant-incident-notification" }
c2661 if { c2659; c2660 }
c2662 if { input["action"] == "transmit" }
c2663 if { input["record_type"] == "early-warning" }
c2664 if { input["legal_basis"] == "true" }
c2665 if { c2662; c2663; c2664 }
c2666 if { input["role"] == "ciso" }
c2667 if { input["action"] == "read" }
c2668 if { input["record_type"] == "significant-incident-notification" }
c2669 if { c2666; c2667; c2668 }
c2670 if { c2554 }
c2670 if { c2559 }
c2670 if { c2564 }
c2670 if { c2569 }
c2670 if { c2573 }
c2670 if { c2577 }
c2670 if { c2581 }
c2670 if { c2585 }
c2670 if { c2590 }
c2670 if { c2594 }
c2670 if { c2598 }
c2670 if { c2603 }
c2670 if { c2608 }
c2670 if { c2612 }
c2670 if { c2617 }
c2670 if { c2621 }
c2670 if { c2625 }
c2670 if { c2628 }
c2670 if { c2631 }
c2670 if { c2635 }
c2670 if { c2639 }
c2670 if { c2642 }
c2670 if { c2646 }
c2670 if { c2650 }
c2670 if { c2654 }
c2670 if { c2658 }
c2670 if { c2661 }
c2670 if { c2665 }
c2670 if { c2669 }
c2671 if { not c2670 }
c2672 if { c2550; c2671 }
rule_50 if { c2672 }
c2673 if { input["action"] == "transmit" }
c2674 if { input["record_type"] == "significant-incident-notification" }
c2675 if { c2673; c2674 }
rule_51 if { c2675 }
c2676 if { input["action"] == "transmit" }
c2677 if { input["record_type"] == "early-warning" }
c2678 if { input["legal_basis"] == "true" }
c2679 if { c2676; c2677; c2678 }
rule_52 if { c2679 }
c2680 if { input["role"] == "ciso" }
c2681 if { input["action"] == "read" }
c2682 if { input["record_type"] == "significant-incident-notification" }
c2683 if { c2680; c2681; c2682 }
rule_53 if { c2683 }
c2684 if { input["action"] == "erase" }
c2685 if { input["record_type"] == "transaction-record" }
c2686 if { input["retention_age_years"] < 5 }
c2687 if { c2684; c2685; c2686 }
c2688 if { input["action"] == "erase" }
c2689 if { input["record_type"] == "transaction-record" }
c2690 if { input["contains_pii"] == "true" }
c2691 if { input["retention_age_years"] >= 5 }
c2692 if { c2688; c2689; c2690; c2691 }
c2693 if { input["role"] == "data-subject" }
c2694 if { input["action"] == "read" }
c2695 if { input["record_type"] == "customer-file" }
c2696 if { input["str_flag"] == "true" }
c2697 if { c2693; c2694; c2695; c2696 }
c2698 if { input["role"] == "data-subject" }
c2699 if { input["action"] == "read" }
c2700 if { input["record_type"] == "customer-file" }
c2701 if { input["contains_pii"] == "true" }
c2702 if { input["str_flag"] == "false" }
c2703 if { c2698; c2699; c2700; c2701; c2702 }
c2704 if { input["role"] == "investigator" }
c2705 if { input["action"] == "display-full-pan" }
c2706 if { input["record_type"] == "cardholder-data" }
c2707 if { c2704; c2705; c2706 }
c2708 if { input["action"] == "log" }
c2709 if { input["record_type"] == "chd-access-event" }
c2710 if { c2708; c2709 }
c2711 if { input["action"] == "purge" }
c2712 if { input["record_type"] == "audit-workpaper" }
c2713 if { input["retention_age_years"] < 7 }
c2714 if { c2711; c2712; c2713 }
c2715 if { input["action"] == "transmit" }
c2716 if { input["record_type"] == "incident-report" }
c2717 if { c2715; c2716 }
c2718 if { input["role"] == "guest" }
c2719 if { input["action"] == "write" }
c2720 if { input["record_type"] == "system-config" }
c2721 if { c2718; c2719; c2720 }
c2722 if { input["action"] == "erase" }
c2723 if { input["record_type"] == "trade-communication" }
c2724 if { input["retention_age_years"] < 5 }
c2725 if { c2722; c2723; c2724 }
c2726 if { input["action"] == "erase" }
c2727 if { input["record_type"] == "trade-communication" }
c2728 if { input["contains_pii"] == "true" }
c2729 if { input["retention_age_years"] >= 5 }
c2730 if { c2726; c2727; c2728; c2729 }
c2731 if { input["action"] == "initiate-payment" }
c2732 if { input["record_type"] == "payment-order" }
c2733 if { input["sole_factor"] == "true" }
c2734 if { c2731; c2732; c2733 }
c2735 if { input["role"] == "customer" }
c2736 if { input["action"] == "initiate-payment" }
c2737 if { input["record_type"] == "payment-order" }
c2738 if { input["sole_factor"] == "false" }
c2739 if { c2735; c2736; c2737; c2738 }
c2740 if { input["action"] == "erase" }
c2741 if { input["record_type"] == "wire-transfer-record" }
c2742 if { input["retention_age_years"] < 5 }
c2743 if { c2740; c2741; c2742 }
c2744 if { input["action"] == "erase" }
c2745 if { input["record_type"] == "wire-transfer-record" }
c2746 if { input["contains_pii"] == "true" }
c2747 if { input["retention_age_years"] >= 5 }
c2748 if { c2744; c2745; c2746; c2747 }
c2749 if { input["action"] == "log" }
c2750 if { input["record_type"] == "admin-activity" }
c2751 if { input["contains_pii"] == "true" }
c2752 if { input["documented_purpose"] == "false" }
c2753 if { c2749; c2750; c2751; c2752 }
c2754 if { input["action"] == "log" }
c2755 if { input["record_type"] == "admin-activity" }
c2756 if { input["documented_purpose"] != "false" }
c2757 if { c2754; c2755; c2756 }
c2758 if { input["role"] == "support-agent" }
c2759 if { input["action"] == "display-full-pan" }
c2760 if { input["record_type"] == "cardholder-data" }
c2761 if { c2758; c2759; c2760 }
c2762 if { input["action"] == "transmit" }
c2763 if { input["record_type"] == "significant-incident-notification" }
c2764 if { c2762; c2763 }
c2765 if { input["role"] == "tpp" }
c2766 if { input["action"] == "read" }
c2767 if { input["record_type"] == "account-data" }
c2768 if { input["qwac_valid"] == "false" }
c2769 if { c2765; c2766; c2767; c2768 }
c2770 if { input["role"] == "tpp" }
c2771 if { input["action"] == "read" }
c2772 if { input["record_type"] == "account-data" }
c2773 if { input["legal_basis"] == "true" }
c2774 if { input["qwac_valid"] == "true" }
c2775 if { c2770; c2771; c2772; c2773; c2774 }
