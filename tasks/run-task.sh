#!/usr/bin/env bash
# Hand one task to the Hermes SDLC process and keep the transcript. Copied
# from tch-fpc's samples/qwen-lora/tasks/run-task.sh (9486080); here the
# main agent defaults to Mistral Large 3 on Bedrock (user, 2026-12-14), not
# tch-fpc's GLM 5. Runs in the Hermes profile pdsft (user, 2026-12-14), whose
# delegation.* uses the local devstral-small-2: no Qwen model takes part.
# Usage: tasks/run-task.sh <Txx>      (reads tasks/<Txx>.md)
#   TURNS  max turns of the main agent (default 150)
#   MAIN_MODEL  main agent model id (default
#               mistral.mistral-large-3-675b-instruct; "config" uses
#               model.default of the profile's config.yaml). In tch-fpc Mistral
#               sometimes printed a tool call as text; the check at the end
#               reports such a run.
#   MAIN_PROVIDER  its provider (default bedrock)
#   HERMES_HOME  the Hermes profile (default ~/.hermes/profiles/pdsft). The
#            run refuses a profile whose delegation model is a Qwen, or whose
#            hooks are not allowlisted.
#   TCH_FPC  the tch-fpc checkout holding docs/DESIGN.md (default ../tch-fpc
#            next to this repository)
# Output: work/tasks/<Txx>-<time>.txt; then run the oracle of the task by hand.
set -euo pipefail
proj=$(cd "$(dirname "$0")/.." && pwd)
t=${1:?usage: run-task.sh <Txx>}
tch=$(cd "${TCH_FPC:-$proj/../tch-fpc}" && pwd)
[ -f "$tch/docs/DESIGN.md" ] || { echo "no $tch/docs/DESIGN.md (set TCH_FPC)" >&2; exit 2; }
export HERMES_HOME=${HERMES_HOME:-$HOME/.hermes/profiles/pdsft}
[ -f "$HERMES_HOME/config.yaml" ] || { echo "no Hermes profile $HERMES_HOME (hermes profile create pdsft --clone)" >&2; exit 2; }
# No Qwen in this repository (DESIGN 8.20): the sub-agent must not be one.
sub=$(sed -n '/^delegation:/,/^[a-z]/s/^  model: *\([^ #]*\).*/\1/p' "$HERMES_HOME/config.yaml")
case $sub in
  *[Qq]wen*|'') echo "the delegation model of $HERMES_HOME is '$sub'; it must not be a Qwen." >&2; exit 2 ;;
esac
# A hook that is not allowlisted does not run, and the SDLC rules go unenforced.
if hermes hooks list 2>&1 | grep -q 'not allowlisted'; then
  echo "hooks of $HERMES_HOME are not allowlisted: approve them first (hermes hooks doctor)." >&2
  exit 2
fi
spec=$proj/tasks/$t.md
[ -f "$spec" ] || { echo "no $spec" >&2; exit 2; }
mkdir -p "$proj/work/tasks"
log=$proj/work/tasks/$t-$(date +%Y%m%d-%H%M%S).txt
prompt="You work in the SDLC project $proj. Read $proj/AGENTS.md first and follow it.
The design is $tch/docs/DESIGN.md (sections 8.12-8.21); read the sections the task names.

$(sed "s|{proj}|$proj|g" "$spec")"
export HIP_VISIBLE_DEVICES=-1 ROCR_VISIBLE_DEVICES=-1
# A resident Hermes gateway keeps the environment of the run that started it,
# and tools and hooks may run in it. Refuse to start when its GPU hiding or
# QLORA_* values differ from this run's (stop the gateway, then retry).
for gw in $(pgrep -f 'hermes_cli.main.* gateway run' || true); do
  genv=$(tr '\0' '\n' < "/proc/$gw/environ" 2>/dev/null || true)
  for v in HIP_VISIBLE_DEVICES ROCR_VISIBLE_DEVICES $(compgen -e | grep '^QLORA_' || true) \
           $(printf '%s\n' "$genv" | sed -n 's/^\(QLORA_[A-Za-z0-9_]*\)=.*/\1/p'); do
    g=$(printf '%s\n' "$genv" | sed -n "s/^$v=//p")
    if [ "$g" != "${!v:-}" ]; then
      echo "Hermes gateway (pid $gw) has $v='$g', this run '${!v:-}'." >&2
      echo "Stop it first: hermes gateway stop (or kill $gw)." >&2
      exit 3
    fi
  done
done
# Bedrock (the main agent) needs a live `aws login` session; T01b1 lost a run
# to an expired one. The identity printed is discarded.
if ! aws sts get-caller-identity > /dev/null 2>&1; then
  echo "AWS session expired or missing: run 'aws login', then retry." >&2
  exit 4
fi
# sdlc.bb delegate (pre_tool_call on delegate_task) puts "First read <this
# file>" at the head of every delegated goal, so the sub-agent reads the task
# itself instead of the main agent's summary.
# The hook must be in ~/.hermes/shell-hooks-allowlist.json (approved once by the user).
# It reads the task file from ~/.hermes/sdlc/current-task, not from the
# environment: hooks may run in a resident Hermes gateway whose environment
# is that of the run that started it. One run at a time.
cur=$HERMES_HOME/sdlc/current-task
mkdir -p "$(dirname "$cur")"
printf '%s\n' "$spec" > "$cur"
# A review left pending by an earlier, interrupted run does not carry over.
rm -f "$(dirname "$cur")/review-pending.tsv"
trap 'rm -f "$cur"' EXIT
# Toolsets: no code_execution (execute_code runs Python, which this project
# forbids; Hermes refused it 21 times in T06 and each refusal cost a re-think).
# Sub-agents never get tools the main agent lacks.
main_args=()
main_model=${MAIN_MODEL:-mistral.mistral-large-3-675b-instruct}
[ "$main_model" != config ] && main_args=(-m "$main_model" --provider "${MAIN_PROVIDER:-bedrock}")
hermes chat -Q "${main_args[@]}" -t terminal,file,skills,todo,delegation --max-turns "${TURNS:-150}" --in "$proj" -q "$prompt" < /dev/null > "$log" 2>&1 || true
echo "$log"
# On Bedrock both GPT-OSS and Mistral sometimes print a tool call as text
# (`to=functions.x`, `<|message|>`, `delegate_task{`) instead of making it;
# the run then ends early. Say so, so the run is not taken as finished.
if grep -qE 'to=functions\.|<\|message\|>|(delegate_task|write_file|patch|terminal|read_file|search_files)\{"|^\{"(tasks|goal|path|command|content)":' "$log"; then
  echo "WARNING: the transcript ends with a tool call printed as text; the run stopped early. Re-run the task." >&2
  exit 5
fi
