# Task 1: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write Q, Σ, δ, q₀ and F? Why did you choose it?

   Answer: I use :states for Q, :alphabet for Σ, :transitions for δ, :start for q₀ and :final for F. I chose this representation because it is simple, easy to read and makes checking transitions easy.

2. Why is the empty word accepted by `even-as` and `div-by-3`? Which state does your automaton end in on it?

   Answer: The empty word contains zero as, and zero is an even number. In div-by-3, the initial remainder is zero, which is divisible by 3. Both automata stay in the accepting state q₀.

3. `exactly-ab` is incomplete. Add the missing dead state on paper. Which transitions lead to it? Compare two choices for a byte outside Σ: rejecting it, as `accepts?` must, or raising an error. Why is rejecting consistent with the definition of a language over Σ?

   Answer: I add a dead state q₃ with the following transitions:
   - q₀ with b → q₃
   - q₁ with a → q₃
   - q₂ with a or b → q₃
   - q₃ with a or b → q₃

Rejecting returns false, while raising an error interrupts the program. Rejecting is correct because a language over Σ contains only words made from symbols in Σ.

4. Why can `div-by-3` not have fewer than 3 states? Give, for each pair of its states, a word that is accepted from one state and rejected from the other.

   Answer: We need three states because division by 3 has three possible remainders: 0, 1 and 2. Each pair of states can be distinguished by a word.

| States | Word           | Accepted from | Rejected from |
| ------ | -------------- | ------------- | ------------- |
| q₀, q₁ | ε (empty word) | q₀            | q₁            |
| q₀, q₂ | ε (empty word) | q₀            | q₂            |
| q₁, q₂ | `1`            | q₁            | q₂            |


Sources and help used (if any):
- I used AI to help with the Janet syntax and DFA implementation.
- I used the official Janet documentation because I am not yet fully familiar with the programming language.
