1. Python data model: Objects, values, and types
The Python data model explains how Python represents and works with objects.

There are three important concepts:
Concept	Meaning	Example
Name	A variable that refers to an object	a
Object	Something that exists in memory	[1, 2]
Value	The actual data stored in an object	1, 2
Type	The kind of object	list, int, str
For example:
a = [1, 2]


- a is the name.
- [1, 2] is the object.
- 1, 2 are the values inside the object.
- list is its type.
Important: A variable in Python does not directly contain the object. It refers to an object.
2. Understand id() and is using lists
Run this code in a scratch Python file:
a = [1, 2]
b = a

b.append(3)

print(a)
print(id(a))
print(id(b))
print(a is b)


Predict the output first
The output will look like this (the actual ID numbers will vary):
[1, 2, 3]
4389123456
4389123456
True


Explanation
Line 1:
a = [1, 2]


Python creates a list object and makes a refer to it.

Line 2:
b = a


Python makes b refer to the SAME object as a.

It does not create another list.

Line 3:
b.append(3)


This modifies the existing list.

Because a and b refer to the same object, both see the change.
What does id() do?
id() returns an object's identity, which is unique during that object's lifetime.
id(a)
id(b)


Because both names refer to the same object, their IDs are equal.
What does is do?
The is operator checks whether two variables refer to the exact same object.
a is b


Output:
True


Because both names refer to the same list.

Remember:
- == checks whether values are equal.
- is checks whether they are the same object.
3. Repeat with integers and strings
Now try:
x = 5
y = x

y += 1

print(x)
print(y)
print(id(x))
print(id(y))
print(x is y)


Expected output
The actual ID numbers will vary, but the results will be:
5
6
<different ID>
<different ID>
False


Why does this behave differently?
The important difference is that integers are immutable.

Immutable means you cannot modify the existing object after it has been created.

Let's understand what happens.

Step 1:
x = 5


x refers to the integer object 5.

Step 2:
y = x


Now both x and y refer to the integer object 5.

Step 3:
y += 1


Python calculates 5 + 1 and makes y refer to the integer object 6.

It does not modify the original integer 5.

Now:
- x refers to 5.
- y refers to 6.
Therefore, x is y is False.
What about strings?
Try:
s1 = "hello"
s2 = s1

s2 += " world"

print(s1)
print(s2)
print(s1 is s2)


Output:
hello
hello world
False


Strings are also immutable. Adding text creates a new string object rather than modifying the existing one.
Mutable vs. immutable types
Mutable	Immutable
Lists	Integers
Dictionaries	Strings
Sets	Tuples
Objects that support modification	Floats
- Mutable: The existing object can be changed.
- Immutable: The existing object cannot be changed.
4. Write two functions: one changes a list, another changes an integer
This step teaches you how Python passes object references to functions.
Function 1: Change a list
def change_list(my_list):
    my_list.append(100)

numbers = [1, 2, 3]

change_list(numbers)

print(numbers)


Output:
[1, 2, 3, 100]


Why?
1. numbers refers to a list object.
2. The function receives a reference to that same object through my_list.
3. my_list.append(100) modifies the existing list.
4. The original numbers variable sees the change.
Function 2: Try to change an integer
def change_integer(num):
    num += 10

number = 5

change_integer(number)

print(number)


Output:
5


Why?
1. number refers to the integer object 5.
2. The function receives a reference to that integer through num.
3. num += 10 creates a new integer value, 15, and reassigns the local name num.
4. The original number still refers to 5.
Main difference
List function	Integer function
Modifies the existing list	Reassigns the local variable
Original list changes	Original integer stays the same
Lists are mutable	Integers are immutable
Important: Python passes object references to functions in both cases. The difference is whether the object itself can be modified.
5. Mutable default argument trap
This is a common Python programming mistake.

Consider:
def add_item(item, my_list=[]):
    my_list.append(item)
    return my_list

print(add_item(1))
print(add_item(2))
print(add_item(3))


Predict the output
You might expect:
[1]
[2]
[3]


But the actual output is:
[1]
[1, 2]
[1, 2, 3]


Why does this happen?
Python evaluates the default argument [] only once, when the function is defined.

Every time you call the function without providing my_list, it uses the same list object.

So:
- First call adds 1.
- Second call adds 2 to the same list.
- Third call adds 3 to the same list.
The list keeps its previous values between function calls.
How do you fix it?
Use None as the default value:
def add_item(item, my_list=None):
    if my_list is None:
        my_list = []

    my_list.append(item)
    return my_list

print(add_item(1))
print(add_item(2))
print(add_item(3))


Output:
[1]
[2]
[3]


Now Python creates a new list each time the function is called without a list argument.

Main lesson: Avoid mutable default arguments such as lists and dictionaries unless sharing that object between calls is intentional.
6. Draw a stack and heap picture for linked_list.py
This part asks you to understand how linked lists use objects and references.

A linked list consists of nodes. Each node stores:
- A value.
- A reference to the next node.
For example, imagine this linked list:
class Node:
    def __init__(self, value):
        self.value = value
        self.next = None

first = Node(10)
second = Node(20)
third = Node(30)

first.next = second
second.next = third


What is the stack?
The stack is a conceptual way to represent function frames and local variable references.

For this example, you can picture the global names as references:
- first refers to the first node.
- second refers to the second node.
- third refers to the third node.
What is the heap?
The heap is where you can picture the Node objects being stored.

Each Node object contains its value and a reference to the next Node.
Draw this in your notes
Stack and heap visualization
Stack / names
first

Node 1

second

Node 2

third

Node 3


Heap / objects
Node 1
value:

10

next:

Node 2


Node 2
value:

20

next:

Node 3


Node 3
value:

30

next:

None


