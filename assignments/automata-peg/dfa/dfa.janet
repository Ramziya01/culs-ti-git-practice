# Task 1: deterministic finite automata.
# Self-check from assignments/automata-peg: janet dfa/test.janet
#
# Choose your own representation of a DFA. The tests only call the three
# functions below and read the four example automata by name.

(defn accepts?
  "True when dfa accepts input, false otherwise."
  [dfa input]
  (var state (dfa :start))

  (each byte input
    (unless (index-of byte (dfa :alphabet))
      (break (set state nil)))

    (set state (get (dfa :transitions) [state byte]))

    (when (nil? state)
      (break)))

  (not (nil? (index-of state (dfa :final)))))


(defn complete?
  "True when every state has a transition for every symbol."
  [dfa]
  (var result true)

  (each state (dfa :states)
    (each byte (dfa :alphabet)
      (when (nil? (get (dfa :transitions) [state byte]))
        (set result false))))

  result)


(defn state-count
  "The number of states of dfa."
  [dfa]
  (length (dfa :states)))


# Even number of a's
(def even-as
  {:states [:q0 :q1]
   :alphabet "ab"
   :start :q0
   :final [:q0]
   :transitions
   {[:q0 (chr "a")] :q1
    [:q0 (chr "b")] :q0
    [:q1 (chr "a")] :q0
    [:q1 (chr "b")] :q1}})


# Binary numbers divisible by 3
(def div-by-3
  {:states [:q0 :q1 :q2]
   :alphabet "01"
   :start :q0
   :final [:q0]
   :transitions
   {[:q0 (chr "0")] :q0
    [:q0 (chr "1")] :q1
    [:q1 (chr "0")] :q2
    [:q1 (chr "1")] :q0
    [:q2 (chr "0")] :q1
    [:q2 (chr "1")] :q2}})


# Words ending with ab
(def ends-with-ab
  {:states [:q0 :q1 :q2]
   :alphabet "ab"
   :start :q0
   :final [:q2]
   :transitions
   {[:q0 (chr "a")] :q1
    [:q0 (chr "b")] :q0
    [:q1 (chr "a")] :q1
    [:q1 (chr "b")] :q2
    [:q2 (chr "a")] :q1
    [:q2 (chr "b")] :q0}})


# Exactly the word ab
(def exactly-ab
  {:states [:q0 :q1 :q2]
   :alphabet "ab"
   :start :q0
   :final [:q2]
   :transitions
   {[:q0 (chr "a")] :q1
    [:q1 (chr "b")] :q2}})
