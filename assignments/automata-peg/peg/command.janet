# Task 3: a command language parsed with a PEG.
# Self-check from assignments/automata-peg: janet peg/test.janet
#
# Write the grammar from the spec as rules of one PEG. Convert numbers,
# escapes and durations with captures inside the grammar, so that :main
# captures exactly one value: the finished dictionary.

# Build the final command dictionary.
(defn make-command [command & fields]
  (def result @{:command command})

  (each [key value] fields
    (put result key value))

  result)


(def grammar
  (peg/compile
    ~{:S (some " ")
      :_ (any " ")

      # Numbers
      :digit (range "09")
      :number (number (some :digit) 10)
      :id (number (* (range "19") (any :digit)) 10)

      # Word boundaries
      :boundary (+ " " -1)

      # Quoted title and escaped characters
      :escaped-quote
        (replace (* "\\" "\"") "\"")

      :escaped-slash
        (replace (* "\\" "\\") "\\")

      :quoted-char
        (+ :escaped-quote
           :escaped-slash
           (capture (* (not (set "\"\\\r\n")) 1)))

      :quoted-title
        (* "\"" (accumulate (some :quoted-char)) "\"")

      # Reserved words and tag markers
      :reserved
        (+ (* "due" :boundary)
           (* "at" :boundary)
           (* "for" :boundary)
           "#")

      # Unquoted title
      :word
        (* (not :reserved)
           (some (* (not (set " #\"\r\n")) 1)))

      :plain-title
        (capture (* :word (any (* :S :word))))

      :title
        (replace (+ :quoted-title :plain-title)
                 ,(fn [title] [:title title]))

      # Tags
      :tag
        (* "#" (capture (some (+ (range "az" "09") "-")))
           (look :boundary))

      :tags
        (replace (group (any (* :S :tag)))
                 ,(fn [tags] [:tags tags]))

      # Date: YYYY-MM-DD
      :year
        (number (repeat 4 :digit) 10)

      :month
        (number (+ (* "0" (range "19"))
                   (* "1" (range "02"))) 10)

      :day
        (number (+ (* "0" (range "19"))
                   (* (range "12") :digit)
                   (* "3" (range "01"))) 10)

      :date
        (replace (* :year "-" :month "-" :day)
                 ,(fn [year month day]
                    [:date {:year year
                            :month month
                            :day day}]))

      # Time: HH:MM
      :hour
        (number (+ (* (range "01") :digit)
                   (* "2" (range "03"))) 10)

      :minute
        (number (* (range "05") :digit) 10)

      :time
        (replace (* :hour ":" :minute)
                 ,(fn [hour minute]
                    [:time {:hour hour
                            :minute minute}]))

      # Duration: NhMm, Nh or Nm
      :hours-minutes
        (replace (* :number "h" :number "m")
                 ,(fn [h m] (+ (* h 60) m)))

      :hours
        (replace (* :number "h")
                 ,(fn [h] (* h 60)))

      :minutes
        (* :number "m")

      :duration
        (replace (+ :hours-minutes :hours :minutes)
                 ,(fn [minutes] [:duration minutes]))

      # Optional command fields
      :at-clause
        (* :S "at" :S :time)

      :due-clause
        (* :S "due" :S :date (opt :at-clause))

      :for-clause
        (* :S "for" :S :duration)

      # List range
      :list-range
        (replace
          (capture (+ "today" "week" "all"))
          ,(fn [value] [:range (keyword value)]))

      # ADD command
      :add
        (* "add" :S
           (constant :add)
           :title
           :tags
           (opt :due-clause)
           (opt :for-clause))

      # START command
      :start
        (* "start" :S
           (constant :start)
           :title
           :tags
           (opt :at-clause))

      # STOP command
      :stop
        (* "stop"
           (constant :stop)
           (opt :at-clause))

      # DONE command
      :done
        (* "done" :S
           (constant :done)
           (replace :id ,(fn [id] [:id id])))

      # LIST command
      :list
        (* "list"
           (constant :list)
           (opt (* :S :list-range))
           :tags)

      # Match the entire line and return one dictionary
      :main
        (replace
          (* (+ :add :start :stop :done :list)
             :_
             -1)
          ,make-command)}))


(defn parse
  "The command line as a dictionary, or nil."
  [line]
  (first (peg/match grammar line)))
