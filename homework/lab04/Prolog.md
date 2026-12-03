
### Exercise 1:

```prolog
edge(a, b).
edge(b, c).
edge(a, d).
edge(d, e).

reachable(X, Y) :- edge(X, Y).
reachable(X, Y) :- edge(X, Z), reachable(Z, Y).
```

### Exercise 2:
- a: true
- b: false
- c: false


### Exercise 3:
1. Which goal fails first? 
    - edge (a,e)
    - reachable(X, Y) :- edge(X, Y), is called, with a,e so it becomes:
    reachable(a, e) :- edge(a, e), and edge(a,e) does not exist.

2. Which edge does Prolog try first from a? 
    - edge(a,b), becuse it is the first one.

3. Where does it backtrack, and what makes it succeed? 
    - edge(d,e). It succeeds because edge(d, e) exists.

### Exercise 4:
- X = b
- X = d
- X = c
- X = e


### Exercise 5:

a. Does it finish? and in what order:
- Yes, because the graph has no cycles.
- X = c
- X = e
- X = b
- X = d

b. Does this search return the shortest routes first?
- No.


### Exercise 6:
a. a -> b -> c -> e and a -> b -> e
b. What does ?- reachable(a, X). return, in order?
- X = b
- X = d
- X = c
- X = e
- X = e

### Exercise 7:
a. Is there a route from a to e?
- yes

b. No, it stuck in the a,b,c circle loop.