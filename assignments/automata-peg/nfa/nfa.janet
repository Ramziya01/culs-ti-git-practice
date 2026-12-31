# Task 2: from NFA to DFA.
# Self-check from assignments/automata-peg: janet nfa/test.janet
# Bonus self-check: janet nfa/test-epsilon.janet
#
# Choose your own representation of an NFA. `nfa->dfa` returns a DFA in
# your own task 1 representation, so it runs on the functions imported here.

(import ../dfa/dfa)


# Find all states reachable through epsilon transitions.
(defn- epsilon-closure [nfa states]
  (def reached @{})

  (each state states
    (put reached state true))

  (var changed true)

  (while changed
    (set changed false)

    (each state (nfa :states)
      (when (get reached state)
        (each next-state
          (get (nfa :transitions) [state :eps] [])
          (unless (get reached next-state)
            (put reached next-state true)
            (set changed true))))))

  (def result @[])

  (each state (nfa :states)
    (when (get reached state)
      (array/push result state)))

  (tuple/slice result))


# Find reachable states after reading one symbol.
(defn- move [nfa states byte]
  (def result @[])

  (each state states
    (each next-state
      (get (nfa :transitions) [state byte] [])
      (array/push result next-state)))

  (epsilon-closure nfa result))


# Check whether a subset contains an accepting state.
(defn- final-subset? [nfa states]
  (var accepted false)

  (each state states
    (when (index-of state (nfa :final))
      (set accepted true)))

  accepted)


(defn nfa-accepts?
  "True when nfa accepts input, false otherwise."
  [nfa input]

  (var states (epsilon-closure nfa [(nfa :start)]))
  (var valid true)

  (each byte input
    (unless (index-of byte (nfa :alphabet))
      (set valid false)
      (break))

    (set states (move nfa states byte)))

  (and valid (final-subset? nfa states)))


(defn nfa->dfa
  "Convert an NFA to a DFA using subset construction."
  [nfa]

  (def start (epsilon-closure nfa [(nfa :start)]))
  (def states @[start])
  (def finals @[])
  (def transitions @{})

  (var i 0)

  (while (< i (length states))
    (def current (get states i))

    (when (final-subset? nfa current)
      (array/push finals current))

    (each byte (nfa :alphabet)
      (def next-state (move nfa current byte))

      (unless (index-of next-state states)
        (array/push states next-state))

      (put transitions [current byte] next-state))

    (++ i))

  {:states states
   :alphabet (nfa :alphabet)
   :start start
   :final finals
   :transitions transitions})


# Third symbol from the end is a.
(def third-from-end-a
  {:states [:q0 :q1 :q2 :q3]
   :alphabet "ab"
   :start :q0
   :final [:q3]
   :transitions
   {[:q0 (chr "a")] [:q0 :q1]
    [:q0 (chr "b")] [:q0]
    [:q1 (chr "a")] [:q2]
    [:q1 (chr "b")] [:q2]
    [:q2 (chr "a")] [:q3]
    [:q2 (chr "b")] [:q3]}})


# Words ending with ab.
(def ends-with-ab-nfa
  {:states [:q0 :q1 :q2]
   :alphabet "ab"
   :start :q0
   :final [:q2]
   :transitions
   {[:q0 (chr "a")] [:q0 :q1]
    [:q0 (chr "b")] [:q0]
    [:q1 (chr "b")] [:q2]}})


# Bonus: a*b*
(def a-star-b-star
  {:states [:q0 :q1]
   :alphabet "ab"
   :start :q0
   :final [:q1]
   :transitions
   {[:q0 (chr "a")] [:q0]
    [:q0 :eps] [:q1]
    [:q1 (chr "b")] [:q1]}})


# Bonus: a+ | b+
(def a-plus-or-b-plus
  {:states [:q0 :q1 :q2 :q3 :q4]
   :alphabet "ab"
   :start :q0
   :final [:q3 :q4]
   :transitions
   {[:q0 :eps] [:q1 :q2]
    [:q1 (chr "a")] [:q3]
    [:q2 (chr "b")] [:q4]
    [:q3 (chr "a")] [:q3]
    [:q4 (chr "b")] [:q4]}})
