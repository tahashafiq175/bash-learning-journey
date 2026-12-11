# Lesson 7: Arrays in Bash Scripting

## Overview

In this lesson, I explored **Arrays in Bash Scripting**, learning how to store, access, modify, manage, and iterate over multiple values using a single variable.

Previously, I worked with individual variables, conditional statements, loops, and functions. Arrays introduce a more organized way of managing collections of data, making Bash scripts more flexible, reusable, and efficient.

This lesson focused on both indexed and associative arrays, along with their practical implementation through Bash scripts.

---

## Learning Objectives

By completing this lesson, I practiced and understood:

- Understanding arrays and their purpose in Bash.
- Creating and initializing indexed arrays.
- Understanding zero-based indexing.
- Accessing individual array elements.
- Retrieving all array elements.
- Understanding the difference between `@` and `*`.
- Adding new elements to existing arrays.
- Updating existing array elements.
- Removing individual elements and entire arrays.
- Finding the number of elements in an array.
- Understanding associative arrays and key-value pairs.
- Iterating over arrays using `for` loops.
- Accessing array indexes during iteration.
- Reading user input directly into arrays.
- Combining arrays with loops to build practical automation scripts.

---

## 1. Introduction to Arrays

An array is a data structure that allows multiple values to be stored under a single variable name.

Instead of creating separate variables for every value, we can organize related information inside one array.

### Without Arrays

```bash
name1="Ali"
name2="Ahmed"
name3="Usman"
name4="Hassan"
```

### With Arrays

```bash
names=("Ali" "Ahmed" "Usman" "Hassan")
```

This approach makes managing multiple values easier and more organized.

---

## 2. Types of Arrays in Bash

Bash primarily supports two types of arrays.

### A. Indexed Arrays

Indexed arrays use numerical indexes to identify individual elements.

```bash
fruits=("Apple" "Banana" "Mango" "Orange")
```

Bash uses zero-based indexing.

| Index | Element |
|---|---|
| 0 | Apple |
| 1 | Banana |
| 2 | Mango |
| 3 | Orange |

Accessing elements:

```bash
echo "${fruits[0]}"
echo "${fruits[1]}"
echo "${fruits[2]}"
```

### B. Associative Arrays

Associative arrays use named keys instead of numerical indexes.

They are useful when information is better represented through key-value pairs.

```bash
declare -A student

student[name]="Ali"
student[age]=22
student[department]="Computer Science"
```

Accessing values:

```bash
echo "${student[name]}"
echo "${student[age]}"
echo "${student[department]}"
```

**Important:** Associative arrays require Bash 4.0 or newer.

---

## 3. Accessing Array Elements

Individual elements can be accessed through their indexes.

```bash
languages=("Java" "Python" "Go" "Bash")

echo "${languages[0]}"
echo "${languages[1]}"
echo "${languages[2]}"
```

To retrieve all elements:

```bash
echo "${languages[@]}"
```

To retrieve all elements as one string:

```bash
echo "${languages[*]}"
```

### Difference Between `@` and `*`

- `"${array[@]}"` preserves individual array elements as separate quoted arguments.
- `"${array[*]}"` combines the elements into a single string when enclosed in double quotes.

Understanding this distinction is particularly important when passing arrays to commands and processing values containing spaces.

---

## 4. Adding Array Elements

New elements can be appended using the `+=` operator.

```bash
fruits=("Apple" "Banana")

fruits+=("Mango")
fruits+=("Orange")

echo "${fruits[@]}"
```

We can also assign values to specific indexes:

```bash
fruits[4]="Grapes"
```

---

## 5. Updating Array Elements

Existing elements can be modified by assigning a new value to their indexes.

```bash
languages=("Java" "Python" "Go")

languages[1]="Bash"

echo "${languages[@]}"
```

The element at index `1` is replaced with `Bash`.

---

## 6. Removing Array Elements

The `unset` command removes an individual array element.

```bash
fruits=("Apple" "Banana" "Mango")

unset 'fruits[1]'

echo "${fruits[@]}"
```

To remove the entire array:

```bash
unset fruits
```

**Important:** Removing an element does not automatically rearrange the remaining indexes.

---

## 7. Finding Array Length

The following syntax returns the number of elements in an array:

```bash
echo "${#fruits[@]}"
```

The `#` operator combined with `@` provides the total number of array elements.

We can also calculate the number of characters in an individual string:

```bash
echo "${#fruits[0]}"
```

---

## 8. Iterating Through Arrays

Arrays become particularly powerful when combined with loops.

Using a `for` loop:

```bash
languages=("Java" "Python" "Go" "Bash")

for language in "${languages[@]}"
do
    echo "$language"
done
```

This automatically processes each array element.

### Iterating Through Array Indexes

We can also retrieve the indexes using:

```bash
"${!languages[@]}"
```

Practical implementation:

```bash
for i in "${!languages[@]}"
do
    echo "Index: $i"
    echo "Language: ${languages[$i]}"
done
```

This approach is useful when both the index and its corresponding value are required.

---

## 9. Reading User Input into Arrays

Bash provides the `read -a` option to store user input directly inside an indexed array.

```bash
echo "Enter your favorite programming languages:"

read -a languages

echo "Your languages are:"

for language in "${languages[@]}"
do
    echo "$language"
done
```

The `-a` option tells Bash to assign the entered words to successive array indexes.

---

## 10. Practical Implementation: Student Management

To combine the concepts learned in this lesson, I practiced building a simple student management script.

```bash
#!/bin/bash

students=("Ali" "Ahmed" "Usman" "Hassan")

echo "===== Student Management ====="

echo "Total Students: ${#students[@]}"

echo "Student List:"

for i in "${!students[@]}"
do
    echo "$((i + 1)). ${students[$i]}"
done

echo "Adding a new student..."

students+=("Taha")

echo "Updated Student List:"

for student in "${students[@]}"
do
    echo "$student"
done
```

### Concepts Applied

- Array declaration and initialization.
- Retrieving the total number of elements.
- Accessing indexes and corresponding values.
- Iterating through arrays using loops.
- Appending new elements.
- Displaying updated array contents.

This practical exercise demonstrated how arrays and loops can work together to manage collections of information.

---

## 11. Important Syntax Reference

| Syntax | Description |
|---|---|
| `arr=(A B C)` | Declare an indexed array |
| `arr[0]=A` | Assign an element |
| `${arr[0]}` | Access an individual element |
| `${arr[@]}` | Retrieve all elements |
| `${arr[*]}` | Expand all elements |
| `${!arr[@]}` | Retrieve array indexes |
| `${#arr[@]}` | Count array elements |
| `${#arr[0]}` | Calculate string length |
| `arr+=(D)` | Append a new element |
| `unset 'arr[0]'` | Remove an individual element |
| `unset arr` | Remove the entire array |
| `read -a arr` | Read input into an indexed array |
| `declare -A arr` | Declare an associative array |

---

## 12. Key Takeaways

After completing this lesson, I now understand that:

1. Arrays allow multiple related values to be stored under one variable name.
2. Indexed arrays use numerical indexes, starting from zero.
3. Associative arrays use named keys to organize information.
4. Array elements can be accessed, modified, appended, and removed.
5. Bash provides built-in expansion syntax for retrieving elements, indexes, and array lengths.
6. Arrays can be combined with loops to process multiple values automatically.
7. User input can be stored directly in arrays using `read -a`.
8. Arrays make Bash scripts more organized and suitable for automation tasks.

---

## What's Next?

**Lesson 8: String Manipulation in Bash Scripting**

The next lesson will explore how Bash handles and processes text.

Planned topics:

- String declaration and initialization.
- String concatenation.
- Finding string length.
- Extracting substrings.
- Replacing text within strings.
- Removing prefixes and suffixes.
- String comparison.
- Pattern matching and basic text processing.

---

## Learning Progress

**Bash Scripting Learning Journey**

| Lesson | Topic | Status |
|---|---|---|
| 01 | Introduction to Bash Scripting | Completed |
| 02 | Script Execution | Completed |
| 03 | Variables and User Input | Completed |
| 04 | Variable Handling and Expansion | Completed |
| 05 | Conditional Statements | Completed |
| 06 | Loops and Iterations | Completed |
| 07 | Arrays in Bash | Completed |
| 08 | String Manipulation | Upcoming |

---

**Learning by doing. Building one concept at a time.**

*Part of my ongoing Bash Scripting Learning Journey, documenting practical knowledge, experiments, and hands-on implementations as I progress towards Linux automation and DevOps engineering.*

