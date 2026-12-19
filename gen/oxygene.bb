;; Oxygene helpers of gen/gen.bb (2026-12-20; cases tests/gen/cases/
;; oxygene.cases.md). The pure part, loaded by gen/gen.bb and by
;; tests/gen/oxygene_test.bb.
(require '[clojure.string :as str])

(defn pin-runtime-config [text]
  ;; a Bin/Ex.runtimeconfig.json with every "version": "A.B.C" made
  ;; "A.B.0", so .NET rolls forward to the patch level the flatpak has: the
  ;; build names the host's (10.0.16), the flatpak's dotnet has 10.0.15 and
  ;; the run ends with exit 150 (BUG-012). As qlora_verify's
  ;; PinRuntimeConfig (T25 2.2)
  (str/replace (str text) #"(\"version\"\s*:\s*\")(\d+)\.(\d+)\.\d+\"" "$1$2.$3.0\""))
