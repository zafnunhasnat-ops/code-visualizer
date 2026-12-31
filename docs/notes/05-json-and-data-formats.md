1. What is JSON?
JSON (JavaScript Object Notation) is a format used to store and exchange data between different programs.

Think of JSON as a common language that allows two programs written in different programming languages to understand the same information.

For example, imagine a Python program needs to send someone's information to a JavaScript application.

Python dictionary:
student = {
    "name": "Alex",
    "age": 20,
    "is_student": True
}


JSON representation:
{
    "name": "Alex",
    "age": 20,
    "is_student": true
}


Notice:
- JSON uses double quotes around strings and keys.
- Python uses True, while JSON uses true.
- JSON is not tied to Python or JavaScript. Many programming languages support it.
2. Serialization and Deserialization
These are two important concepts when working with JSON.

Serialization means converting data in a program into a format that can be stored or transferred.

Deserialization means taking that formatted data and converting it back into something a program can use.

Think about it like this:
Serialization
Python dictionary
JSON string

Convert data into a transferable format

Data can be saved or sent between programs

Deserialization
JSON string
Python dictionary

Convert the data back into a usable object


Using Python's json module
Python has a built-in module called json that handles these conversions.

A. json.dumps() — Serialization

The dumps() function converts a Python object into a JSON string.
import json

student = {
    "name": "Alex",
    "age": 20,
    "is_student": True
}

json_string = json.dumps(student)

print(json_string)
print(type(json_string))


Output:
{"name": "Alex", "age": 20, "is_student": true}
<class 'str'>


Notice that the result is now a string (str), not a dictionary.

B. json.loads() — Deserialization

The loads() function converts a JSON string back into a Python object.
python_data = json.loads(json_string)

print(python_data)
print(type(python_data))


Output:
{'name': 'Alex', 'age': 20, 'is_student': True}
<class 'dict'>


Important distinction:
Function	Purpose
json.dumps()	Python object → JSON string
json.loads()	JSON string → Python object
json.dump()	Write JSON directly to a file
json.load()	Read JSON directly from a file
Remember: dumps and loads work with strings, while dump and load work with files.
3. The Six JSON Value Types
JSON supports six main value types.
JSON type	Example	Python equivalent
String	"""Alex"""	str
Number	20, 3.14	int, float
Boolean	true, false	True, False
Null	null	None
Object	"{""age"": 20}"	dict
Array	[1, 2, 3]	list
Here is an example combining all six:
{
    "name": "Alex",
    "age": 20,
    "gpa": 3.5,
    "is_student": true,
    "graduation_date": null,
    "courses": ["CS210", "CS250"],
    "address": {
        "city": "Amherst",
        "state": "MA"
    }
}


Notice that objects and arrays can contain other JSON values.
What Python values cannot JSON store?
Not every Python object can automatically be converted into JSON.

For example:
import json

data = {
    "courses": {"CS210", "CS250"}
}

print(json.dumps(data))


This produces an error:
TypeError: Object of type set is not JSON serializable


Why?

Because JSON does not have a built-in set type.

Other examples that cannot be serialized automatically include:
- Python sets (set)
- Custom class instances
- Functions
- File objects
- Certain special Python objects, such as datetime objects
What happens when Python encounters an unsupported value?

It raises a TypeError because it does not know how to represent that object in JSON.

You can sometimes solve this by converting the unsupported value into a supported type.

For example:
data = {
    "courses": {"CS210", "CS250"}
}

json_string = json.dumps(data, default=list)

print(json_string)


The set gets converted into a list before serialization.

One important detail: sets are unordered, so their resulting list order is not guaranteed.
4. What is JSON Schema?
JSON tells us how data is formatted, but it does not automatically tell us whether the data has the correct structure or contains the right information.

This is where JSON Schema comes in.

JSON Schema is a way to describe the expected structure of JSON data and validate whether the data follows those rules.

Imagine you are building a student registration application.

You expect every student record to contain:
- A name that is a string.
- An age that is a number.
- An email that is a string.
You can describe those expectations using a JSON Schema:
{
    "type": "object",
    "properties": {
        "name": {
            "type": "string"
        },
        "age": {
            "type": "number"
        },
        "email": {
            "type": "string"
        }
    },
    "required": ["name", "age", "email"]
}


This schema describes what valid student data should look like.

For example:
Valid JSON data
Valid

{
  "name": "Alex",
  "age": 20,
  "email": "alex@example.com"
}


Invalid JSON data
Invalid

{
  "name": "Alex",
  "age": "twenty",
  "email": "alex@example.com"
}


The age is a string instead of a number, so it violates the schema.

Why is JSON Schema useful?

It helps programs agree on:
- What fields must exist.
- What types those fields should have.
- Which fields are optional or required.
- What values are allowed.
It catches incorrect data before it causes problems elsewhere in an application.
5. Why does a version number inside a data format help when the format changes later?
A version number identifies which version of a data format a program is using.

Imagine you build an application that stores student information.

Your original format might look like this:
{
    "version": 1,
    "name": "Alex",
    "age": 20
}


Later, you decide to change the format by adding a new required field:
{
    "version": 2,
    "name": "Alex",
    "age": 20,
    "email": "alex@example.com"
}


Now imagine another program receives student data.

Without a version number, the receiving program might not know whether it is receiving the old format or the new format.

With a version number, it can check:
if data["version"] == 1:
    # Handle the old format
    pass

elif data["version"] == 2:
    # Handle the new format
    pass


Answer:

A version number helps programs identify which format of data they are receiving. When a data format changes, such as adding, removing, or renaming fields, older programs might not understand the new structure. A version number allows programs to recognize different formats and handle them appropriately. This makes applications easier to update without unexpectedly breaking compatibility with older data or programs.
6. What is the difference between data a program produces and data another program consumes, and why does a written contract between them help?
This introduces two important concepts: producers and consumers.
Producer
A producer is a program that creates or sends data.

For example, a Python application might collect student information and produce JSON data.
student = {
    "name": "Alex",
    "age": 20
}


The Python application is the producer because it creates the data.
Consumer
A consumer is a program that receives and uses the data produced by another program.

For example, a JavaScript application might receive that JSON data and display the student's information on a website.

The JavaScript application is the consumer because it uses the data.
How they work together
Producer (Python application)

Creates student information

JSON data

Consumer (JavaScript application)

Receives and displays student information


What is a written contract?
A written contract is an agreed-upon set of rules that describes what data the producer must provide and what the consumer can expect to receive.

For example, both programs agree that student data must look like this:
{
    "name": "Alex",
    "age": 20,
    "email": "alex@example.com"
}


The contract might specify:
1. name must be a string.
2. age must be a number.
3. email must be a string.
4. All three fields are required.
Now both programs know exactly what to expect.

What happens without a contract?

Imagine the producer suddenly changes:
{
    "student_name": "Alex",
    "age": 20
}


But the consumer is still looking for a field called "name".

The consumer might fail because the expected field is missing.

A written contract prevents this kind of misunderstanding by making the expected data structure clear.

Answer:

A producer is a program that creates and sends data, while a consumer is a program that receives and uses that data. For example, a Python application might produce JSON data, and a JavaScript application might consume it. A written contract helps both programs agree on the data's structure, required fields, and value types. This prevents misunderstandings, reduces errors, and makes it easier to update one program without unexpectedly breaking the other.
