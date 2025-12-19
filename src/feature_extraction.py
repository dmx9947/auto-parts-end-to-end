def extract_flags(note_text: str):
    t = (note_text or "").lower()

    squeal_words = ["squeal", "squeaking", "screech", "noise"]
    vibration_words = ["vibration", "shake", "shudder", "judder"]
    pull_words = ["pull", "pulling", "drift", "veer"]

    squeal = 1 if any(w in t for w in squeal_words) else 0
    vibration = 1 if any(w in t for w in vibration_words) else 0
    pull = 1 if any(w in t for w in pull_words) else 0

    return squeal, vibration, pull
