[1mdiff --git i/supply-chain/audits.toml w/supply-chain/audits.toml[m
[1mindex 2772ccb..3b30b8a 100644[m
[1m--- i/supply-chain/audits.toml[m
[1m+++ w/supply-chain/audits.toml[m
[36m@@ -2,3 +2,9 @@[m
 # cargo-vet audits file[m
 [m
 [audits][m
[1;36m+[m
[32m+[m[32m[[trusted.rustls]][m
[1;36m+[m[1;36mcriteria = "safe-to-deploy"[m
[32m+[m[32muser-id = 2751 # Joe Birr-Pixton (ctz)[m
[32m+[m[32mstart = "2019-04-02"[m
[32m+[m[32mend = "2027-11-30"[m
[1mdiff --git i/supply-chain/config.toml w/supply-chain/config.toml[m
[1mindex 1c517f5..4838824 100644[m
[1m--- i/supply-chain/config.toml[m
[1m+++ w/supply-chain/config.toml[m
[36m@@ -502,10 +502,6 @@[m [mcriteria = "safe-to-deploy"[m
 version = "0.4.1"[m
 criteria = "safe-to-deploy"[m
 [m
[31m-[[exemptions.rustls]][m
[31m-version = "0.23.40"[m
[1;35m-criteria = "safe-to-deploy"[m
[1;35m-[m
 [[exemptions.rustls-native-certs]][m
 version = "0.8.4"[m
 criteria = "safe-to-deploy"[m
[1mdiff --git i/supply-chain/imports.lock w/supply-chain/imports.lock[m
[1mindex 2379498..8f7f8dc 100644[m
[1m--- i/supply-chain/imports.lock[m
[1m+++ w/supply-chain/imports.lock[m
[36m@@ -15,6 +15,13 @@[m [muser-id = 4484[m
 user-login = "hsivonen"[m
 user-name = "Henri Sivonen"[m
 [m
[32m+[m[32m[[publisher.rustls]][m
[32m+[m[32mversion = "0.23.43"[m
[32m+[m[32mwhen = "2026-07-29"[m
[32m+[m[32muser-id = 2751[m
[32m+[m[32muser-login = "ctz"[m
[32m+[m[32muser-name = "Joe Birr-Pixton"[m
[1;36m+[m
 [[publisher.unicode-xid]][m
 version = "0.2.6"[m
 when = "2024-09-19"[m
[36m@@ -370,16 +377,16 @@[m [mstart = "2019-03-29"[m
 end = "2023-05-04"[m
 renew = false[m
 notes = "I've reviewed every source contribution that was neither authored nor reviewed by Mozilla."[m
[31m-aggregated-from = "https://hg.mozilla.org/mozilla-central/raw-file/tip/supply-chain/audits.toml"[m
[32m+[m[32maggregated-from = "https://raw.githubusercontent.com/mozilla-firefox/firefox/main/supply-chain/audits.toml"[m
 [m
 [[audits.mozilla.wildcard-audits.encoding_rs]][m
 who = "Henri Sivonen <hsivonen@hsivonen.fi>"[m
 criteria = "safe-to-deploy"[m
 user-id = 4484 # Henri Sivonen (hsivonen)[m
 start = "2019-02-26"[m
[31m-end = "2025-10-23"[m
[31m-notes = "I, Henri Sivonen, wrote encoding_rs for Gecko and have reviewed contributions by others. There are two caveats to the certification: 1) The crate does things that are documented to be UB but that do not appear to actually be UB due to integer types differing from the general rule; https://github.com/hsivonen/encoding_rs/issues/79 . 2) It would be prudent to re-review the code that reinterprets buffers of integers as SIMD vectors; see https://github.com/hsivonen/encoding_rs/issues/87 ."[m
[31m-aggregated-from = "https://hg.mozilla.org/mozilla-central/raw-file/tip/supply-chain/audits.toml"[m
[32m+[m[32mend = "2027-09-07"[m
[32m+[m[32mnotes = "I, Henri Sivonen, wrote encoding_rs for Gecko and have reviewed contributions by others."[m
[32m+[m[32maggregated-from = "https://raw.githubusercontent.com/mozilla-firefox/firefox/main/supply-chain/audits.toml"[m
 [m
 [[audits.mozilla.wildcard-audits.unicode-xid]][m
 who = "Manish Goregaokar <manishsmail@gmail.com>"[m
[36m@@ -388,91 +395,91 @@[m [muser-id = 1139 # Manish Goregaokar (Manishearth)[m
 start = "2019-07-25"[m
 end = "2027-04-23"[m
 notes = "All code written or reviewed by Manish"[m
[31m-aggregated-from = "https://hg.mozilla.org/mozilla-central/raw-file/tip/supply-chain/audits.toml"[m
[32m+[m[32maggregated-from = "https://raw.githubusercontent.com/mozilla-firefox/firefox/main/supply-chain/audits.toml"[m
 [m
 [[audits.mozilla.wildcard-audits.utf8_iter]][m
[31m-who = "Makoto Kato <m_kato@ga2.so-net.ne.jp>"[m
[32m+[m[32mwho = "Henri Sivonen <hsivonen@hsivonen.fi>"[m
 criteria = "safe-to-deploy"[m
 user-id = 4484 # Henri Sivonen (hsivonen)[m
 start = "2022-04-19"[m
[31m-end = "2024-06-16"[m
[31m-notes = "Maintained by Henri Sivonen who works at Mozilla."[m
[31m-aggregated-from = "https://hg.mozilla.org/mozilla-central/raw-file/tip/supply-chain/audits.toml"[m
[32m+[m[32mend = "2027-10-30"[m
[32m+[m[32mnotes = "I wrote this crate."[m
[32m+[m[32maggregated-from = "https://raw.githubusercontent.com/mozilla-firefox/firefox/main/supply-chain/audits.toml"[m
 [m
 [[audits.mozilla.audits.adler2]][m
 who = "Erich Gubler <erichdongubler@gmail.com>"[m
 criteria = "safe-to-deploy"[m
 delta = "2.0.0 -> 2.0.1"[m
[31m-aggregated-from = "https://hg.mozilla.org/mozilla-central/raw-file/tip/supply-chain/audits.toml"[m
[32m+[m[32maggregated-from = "https://raw.githubusercontent.com/mozilla-firefox/firefox/main/supply-chain/audits.toml"[m
 [m
 [[audits.mozilla.audits.core-foundation]][m
 who = "Teodor Tanasoaia <ttanasoaia@mozilla.com>"[m
 criteria = "safe-to-deploy"[m
 delta = "0.9.3 -> 0.9.4"[m
 notes = "I've reviewed every source contribution that was neither authored nor reviewed by Mozilla."[m
[31m-aggregated-from = "https://hg.mozilla.org/mozilla-central/raw-file/tip/supply-chain/audits.toml"[m
[32m+[m[32maggregated-from = "https://raw.githubusercontent.com/mozilla-firefox/firefox/main/supply-chain/audits.toml"[m
 [m
 [[audits.mozilla.audits.fnv]][m
 who = "Bobby Holley <bobbyholley@gmail.com>"[m
 criteria = "safe-to-deploy"[m
 version = "1.0.7"[m
 notes = "Simple hasher implementation with no unsafe code."[m
[31m-aggregated-from = "https://hg.mozilla.org/mozilla-central/raw-file/tip/supply-chain/audits.toml"[m
[32m+[m[32maggregated-from = "https://raw.githubusercontent.com/mozilla-firefox/firefox/main/supply-chain/audits.toml"[m
 [m
 [[audits.mozilla.audits.form_urlencoded]][m
 who = "Valentin Gosu <valentin.gosu@gmail.com>"[m
 criteria = "safe-to-deploy"[m
 version = "1.2.0"[m
[31m-aggregated-from = "https://hg.mozilla.org/mozilla-central/raw-file/tip/supply-chain/audits.toml"[m
[32m+[m[32maggregated-from = "https://raw.githubusercontent.com/mozilla-firefox/firefox/main/supply-chain/audits.toml"[m
 [m
 [[audits.mozilla.audits.form_urlencoded]][m
 who = "Valentin Gosu <valentin.gosu@gmail.com>"[m
 criteria = "safe-to-deploy"[m
 delta = "1.2.0 -> 1.2.1"[m
[31m-aggregated-from = "https://hg.mozilla.org/mozilla-central/raw-file/tip/supply-chain/audits.toml"[m
[32m+[m[32maggregated-from = "https://raw.githubusercontent.com/mozilla-firefox/firefox/main/supply-chain/audits.toml"[m
 [m
 [[audits.mozilla.audits.form_urlencoded]][m
 who = "edgul <ed.guloien@gmail.com>"[m
 criteria = "safe-to-deploy"[m
 delta = "1.2.1 -> 1.2.2"[m
[31m-aggregated-from = "https://hg.mozilla.org/mozilla-central/raw-file/tip/supply-chain/audits.toml"[m
[32m+[m[32maggregated-from = "https://raw.githubusercontent.com/mozilla-firefox/firefox/main/supply-chain/audits.toml"[m
 [m
 [[audits.mozilla.audits.hashbrown]][m
 who = "Erich Gubler <erichdongubler@gmail.com>"[m
 criteria = "safe-to-deploy"[m
 delta = "0.15.5 -> 0.16.0"[m
[31m-aggregated-from = "https://hg.mozilla.org/mozilla-central/raw-file/tip/supply-chain/audits.toml"[m
[32m+[m[32maggregated-from = "https://raw.githubusercontent.com/mozilla-firefox/firefox/main/supply-chain/audits.toml"[m
 [m
 [[audits.mozilla.audits.hashbrown]][m
 who = "Erich Gubler <erichdongubler@gmail.com>"[m
 criteria = "safe-to-deploy"[m
 delta = "0.16.0 -> 0.16.1"[m
[31m-aggregated-from = "https://hg.mozilla.org/mozilla-central/raw-file/tip/supply-chain/audits.toml"[m
[32m+[m[32maggregated-from = "https://raw.githubusercontent.com/mozilla-firefox/firefox/main/supply-chain/audits.toml"[m
 [m
 [[audits.mozilla.audits.hashbrown]][m
 who = "Erich Gubler <erichdongubler@gmail.com>"[m
 criteria = "safe-to-deploy"[m
 delta = "0.16.1 -> 0.17.0"[m
[31m-aggregated-from = "https://hg.mozilla.org/mozilla-central/raw-file/tip/supply-chain/audits.toml"[m
[32m+[m[32maggregated-from = "https://raw.githubusercontent.com/mozilla-firefox/firefox/main/supply-chain/audits.toml"[m
 [m
 [[audits.mozilla.audits.hashbrown]][m
 who = "Erich Gubler <erichdongubler@gmail.com>"[m
 criteria = "safe-to-deploy"[m
 delta = "0.17.0 -> 0.17.1"[m
[31m-aggregated-from = "https://hg.mozilla.org/mozilla-central/raw-file/tip/supply-chain/audits.toml"[m
[32m+[m[32maggregated-from = "https://raw.githubusercontent.com/mozilla-firefox/firefox/main/supply-chain/audits.toml"[m
 [m
 [[audits.mozilla.audits.indexmap]][m
 who = "Erich Gubler <erichdongubler@gmail.com>"[m
 criteria = "safe-to-deploy"[m
 delta = "2.8.0 -> 2.11.4"[m
[31m-aggregated-from = "https://hg.mozilla.org/mozilla-central/raw-file/tip/supply-chain/audits.toml"[m
[32m+[m[32maggregated-from = "https://raw.githubusercontent.com/mozilla-firefox/firefox/main/supply-chain/audits.toml"[m
 [m
 [[audits.mozilla.audits.indexmap]][m
 who = "Ben Dean-Kawamura <bdk@mozilla.com>"[m
 criteria = "safe-to-deploy"[m
 delta = "2.11.4 -> 2.14.0"[m
 notes = "Mostly internal refactorings.  No new unsafe code."[m
[31m-aggregated-from = "https://hg.mozilla.org/mozilla-central/raw-file/tip/supply-chain/audits.toml"[m
[32m+[m[32maggregated-from = "https://raw.githubusercontent.com/mozilla-firefox/firefox/main/supply-chain/audits.toml"[m
 [m
 [[audits.mozilla.audits.proc-macro2]][m
 who = "Jan-Erik Rediger <jrediger@mozilla.com>"[m
[36m@@ -490,13 +497,13 @@[m [maggregated-from = "https://raw.githubusercontent.com/mozilla/glean/main/supply-c[m
 who = "Erich Gubler <erichdongubler@gmail.com>"[m
 criteria = "safe-to-deploy"[m
 delta = "1.14.0 -> 1.15.1"[m
[31m-aggregated-from = "https://hg.mozilla.org/mozilla-central/raw-file/tip/supply-chain/audits.toml"[m
[32m+[m[32maggregated-from = "https://raw.githubusercontent.com/mozilla-firefox/firefox/main/supply-chain/audits.toml"[m
 [m
 [[audits.mozilla.audits.strsim]][m
 who = "Ben Dean-Kawamura <bdk@mozilla.com>"[m
 criteria = "safe-to-deploy"[m
 delta = "0.10.0 -> 0.11.1"[m
[31m-aggregated-from = "https://hg.mozilla.org/mozilla-central/raw-file/tip/supply-chain/audits.toml"[m
[32m+[m[32maggregated-from = "https://raw.githubusercontent.com/mozilla-firefox/firefox/main/supply-chain/audits.toml"[m
 [m
 [[audits.mozilla.audits.synstructure]][m
 who = "Nika Layzell <nika@thelayzells.com>"[m
[36m@@ -508,7 +515,7 @@[m [maggregated-from = "https://raw.githubusercontent.com/mozilla/cargo-vet/main/supp[m
 who = "Drew Willcoxon <adw@mozilla.com>"[m
 criteria = "safe-to-deploy"[m
 delta = "0.1.0 -> 0.1.1"[m
[31m-aggregated-from = "https://hg.mozilla.org/mozilla-central/raw-file/tip/supply-chain/audits.toml"[m
[32m+[m[32maggregated-from = "https://raw.githubusercontent.com/mozilla-firefox/firefox/main/supply-chain/audits.toml"[m
 [m
 [[audits.mozilla.audits.utf8parse]][m
 who = "Nika Layzell <nika@thelayzells.com>"[m
[36m@@ -525,11 +532,11 @@[m [mA lot of unsafe code here, included as a dependency of serde_json.[m
 The testing is very thorough, validating all 32-bit floats, and 100m[m
 random 64-bit floats. No unsafe imports.[m
 """[m
[31m-aggregated-from = "https://hg.mozilla.org/mozilla-central/raw-file/tip/supply-chain/audits.toml"[m
[32m+[m[32maggregated-from = "https://raw.githubusercontent.com/mozilla-firefox/firefox/main/supply-chain/audits.toml"[m
 [m
 [[audits.mozilla.audits.zmij]][m
 who = "Ben Dean-Kawamura <bdk@mozilla.com>"[m
 criteria = "safe-to-deploy"[m
 delta = "1.0.20 -> 1.0.21"[m
 notes = "Almost no code changes.  No new unsafe code."[m
[31m-aggregated-from = "https://hg.mozilla.org/mozilla-central/raw-file/tip/supply-chain/audits.toml"[m
[32m+[m[32maggregated-from = "https://raw.githubusercontent.com/mozilla-firefox/firefox/main/supply-chain/audits.toml"[m
