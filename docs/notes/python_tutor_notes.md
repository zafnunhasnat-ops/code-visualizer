. What did you observe when running the three programs?
factorial.py
- The function is called with an argument.
- Local variables are created inside the function.
- The loop variable changes with each iteration.
- The result variable is updated each time the loop runs.
- The function returns the final factorial value.
aliasing.py
- Variables can refer to the same object in memory.
- Assigning one variable to another does not necessarily create a new object.
- Modifying a shared object through one variable affects what the other variable sees.
- Reassigning a variable changes its reference, not necessarily the object itself.
loop_sum.py
- The loop repeats for every item in the list.
- The loop variable changes during each iteration.
- The total variable gets updated each time.
- The loop stops when there are no more items.
2. What kinds of things can change during each step?
The following things can change:
1. A new variable can be created.
2. An existing variable can receive a new value.
3. A new object can be created.
4. An object's contents can change.
5. A variable can point to a different object.
6. A function can be called.
7. A function can return a value.
8. The current execution line can change.
9. A loop can start another iteration.
10. A function's local variables can disappear when it returns.
3. What happens in aliasing.py?
Using the example:
a = [10, 20, 30]
b = a
b.append(40)
c = [50, 60]
a = c


Step	Variables	Objects
1	a → Object 1	Object 1: [10, 20, 30]
2	a → Object 1, b → Object 1	Object 1: [10, 20, 30]
3	a → Object 1, b → Object 1	Object 1: [10, 20, 30, 40]
4	a → Object 1, b → Object 1, c → Object 2	Object 1: [10, 20, 30, 40], Object 2: [50, 60]
5	a → Object 2, b → Object 1, c → Object 2	Object 1: [10, 20, 30, 40], Object 2: [50, 60]
Important observation: a and b initially point to the same list. When b modifies the list, the change is visible through a. Later, a = c makes a point to a different object.
4. What happens in the Network tab?
When running a program in Python Tutor:
- The browser sends your Python code to the server.
- The server processes the code and generates execution information.
- The server sends the execution information back to the browser.
- The browser uses that information to display the program's execution steps.
The Network tab lets you inspect the requests and responses exchanged between the browser and server.

You should look at the request method, payload, and response.
5. Definitions
Term	Answer
Tracer	A component that executes or monitors a program and records its execution.
Trace	A sequence of recorded program states during execution.
Player	The interface that lets users view and navigate through the execution trace.
Step	One individual point in the execution, showing the program's state at that moment.
Final takeaway
The main thing this assignment teaches is that a program has a state that changes as each instruction executes.
