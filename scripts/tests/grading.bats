#!/usr/bin/env bats

@test "a Python exercise submission is graded" {
  [[ "$ENV_NAME" == "exercises-notebook" ]] || skip "No exercise-checking machinery on this tier"
  python - <<'PY'
from protowhat.failure import TestFail
from pythonwhat.test_exercise import prep_context, setup_state

_, checks = prep_context()


def is_correct(submission):
    setup_state(pec="", stu_code=submission, sol_code="answer = 42")
    try:
        checks["Ex"]().check_object("answer").has_equal_value()
    except TestFail:
        return False
    return True


assert is_correct("answer = 42")
assert not is_correct("answer = 41")
PY
}
