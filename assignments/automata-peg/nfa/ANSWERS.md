# Task 2: answers

Answer in a few sentences each, in your own words.
1. Your representation: how do you write an NFA, and how is a DFA state named after a set of NFA states? Did you have to change task 1 for it?

   Answer: I use the same representation as in Task 1, but each transition can lead to multiple states instead of just one. Each DFA state is represented by a tuple containing the possible NFA states. I did not need to change Task 1.

   ![NFA ending with ab](./assets/word-ending-with-ab.png)

2. An NFA with n states can need a DFA with up to 2ⁿ states. Why exactly 2ⁿ, and why is that an upper bound?

   Answer: Each NFA state can either be included or not included in a subset. This gives 2ⁿ possible subsets. It is an upper bound because not all subsets are necessarily reachable.

3. Why does `third-from-end-a` need all 8 states, so that no smaller DFA exists? Hint: what must the DFA remember about the last three symbols? Find two words that end in different states and a suffix that tells them apart.

   Answer: The DFA must remember the last three symbols, giving 2³ = 8 possible combinations. Any two different combinations can be distinguished by adding enough symbols to move a differing symbol into the third position from the end. For example, `aaa` and `aab` can be distinguished by adding `bb`. The word `aaabb` is accepted, but `aabbb` is rejected.

   ![NFA to DFA conversion](./assets/conversion.png)

4. Your construction builds only reachable subsets. For `third-from-end-a`, how many of the 16 subsets of {q0, q1, q2, q3} are never reached, and why do all reached ones contain q0?

   Answer: Eight subsets are never reached. All reachable subsets contain q0 because it is the initial state and has a loop on both `a` and `b`. Therefore, q0 always remains a possible state.

5. Bonus only: what is the ε-closure, and where in `nfa-accepts?` and `nfa->dfa` did you have to apply it?

   Answer: The ε-closure is the set of states that can be reached without reading any input symbol, including the original states. I applied it to the initial state and after every symbol transition in both functions.

   ![Epsilon NFA example](./assets/word-ending-with-ab-epsilon.png)

   ![Bonus epsilon NFA](./assets/bonus-a-b.png)


Sources and help used (if any):
- I used AI to help with the Janet syntax and DFA implementation.
- I used the official Janet documentation because I am not yet fully familiar with the programming language.
