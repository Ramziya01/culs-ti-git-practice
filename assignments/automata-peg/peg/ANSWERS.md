# Task 3: answers

Answer in a few sentences each, in your own words.

1. Is the set of valid command lines a regular language? Argue why or why not. If it is, why is a PEG still a good tool for this task?

   Answer: Yes, it is a regular language because the commands follow fixed patterns and do not require recursive or nested structures. A PEG is still useful because it makes the grammar easier to read and allows me to extract and convert values while parsing.

2. `add Pay rent due 2026-02-31` parses, but there is no 31 February. Is that a problem of syntax or of semantics? Where would you check it, and why not in the grammar?

   Answer: This is a semantic problem because the date has the correct format, but it does not exist. I would check it after parsing using a date validation function. This keeps the grammar simple and separates syntax from calendar rules.

3. What happens with `for 1h30m` if DURATION tries `Nh` before `NhMm`? Explain it with how ordered choice and the full-line match work.

   Answer: The PEG matches `1h` first and leaves `30m` unread. Because ordered choice uses the first successful match, it does not try the longer alternative again. The full-line match then fails because there is still text left. That is why `NhMm` must come before `Nh`.

4. A context-free grammar can be ambiguous: one string, two parse trees. Why can a PEG never return two different results for one input? What does it give up in exchange?

   Answer: A PEG uses ordered choice, so it always selects the first successful alternative. This makes parsing deterministic and prevents multiple parse results. In exchange, it gives up the ability to represent all possible interpretations of an ambiguous input, and the order of the rules becomes important.

Sources and help used (if any):
- I used AI to help with the Janet syntax and DFA implementation.
- I used the official Janet documentation because I am not yet fully familiar with the programming language.
