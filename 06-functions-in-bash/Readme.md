# Bash Scripting Learning Journey – Lesson 6: Functions

## Overview

This lesson focuses on **Functions in Bash Scripting**, an essential programming concept that helps developers write reusable, modular, organized, and maintainable shell scripts.

As Bash scripts become larger and more complex, writing all commands in a single block makes code difficult to understand, maintain, and troubleshoot.

Functions solve this problem by allowing us to group related commands into reusable blocks of code that can be executed whenever required.

Instead of repeatedly writing the same instructions, we can define a function once and call it multiple times.

In this lesson, I explored function declaration, execution, arguments, return statuses, variable scope, and the integration of functions with previously learned Bash concepts.

---

## Learning Objectives

By completing this lesson, I practiced and explored:

- Understanding functions and their importance in Bash.
- Defining functions using different syntaxes.
- Calling and executing functions.
- Understanding the difference between function definition and function execution.
- Passing arguments to functions.
- Accessing positional parameters inside functions.
- Working with `$1`, `$2`, `$3`, `$#`, `$@`, and `$*`.
- Understanding function return statuses.
- Using `return` to communicate execution status.
- Using `echo` and command substitution to produce and capture output.
- Understanding local and global variables.
- Using the `local` keyword to control variable scope.
- Combining functions with conditional statements.
- Combining functions with loops.
- Creating reusable and modular scripts.
- Building practical system-information and automation scripts.

---

## 1. Introduction to Functions

A function is a reusable block of code designed to perform a specific task.

Consider a situation where we need to perform the same operation multiple times.

Without functions, we may have to write the same commands repeatedly.

Example without functions:

```bash
#!/bin/bash

echo "Welcome to Bash Scripting"
echo "Welcome to Bash Scripting"
echo "Welcome to Bash Scripting"
```

Using functions:

```bash
#!/bin/bash

welcome() {
    echo "Welcome to Bash Scripting"
}

welcome
welcome
welcome
```

The function allows us to define the logic once and reuse it whenever required.

### Benefits of Functions

- Code reusability.
- Reduced code duplication.
- Better organization.
- Improved readability.
- Easier debugging and maintenance.
- Modular programming.
- Simplified automation.

---

## 2. Defining Functions in Bash

Bash provides two commonly used syntaxes for defining functions.

### Method 1: Standard Function Declaration

```bash
function_name() {
    commands
}
```

Example:

```bash
greet() {
    echo "Hello, Welcome!"
}
```

### Method 2: Using the `function` Keyword

```bash
function function_name {
    commands
}
```

Example:

```bash
function greet {
    echo "Hello, Welcome!"
}
```

Both syntaxes are valid in Bash.

### Important Concept

Defining a function does not automatically execute its commands.

A function must be explicitly called to execute its instructions.

---

## 3. Calling and Executing Functions

To execute a function, simply write its name.

Example:

```bash
#!/bin/bash

greet() {
    echo "Hello!"
    echo "Welcome to Linux."
}

greet
```

Output:

```text
Hello!
Welcome to Linux.
```

A function can be called multiple times within the same script.

```bash
#!/bin/bash

welcome() {
    echo "Welcome to Bash Learning"
}

welcome
welcome
welcome
```

Each function call executes the same block of code.

---

## 4. Function Arguments and Parameters

Functions can receive information through arguments.

This makes functions more flexible because the same function can process different values without modifying its internal logic.

Example:

```bash
#!/bin/bash

greet() {
    echo "Hello $1"
}

greet "Taha"
greet "Ali"
```

Output:

```text
Hello Taha
Hello Ali
```

Here, `$1` represents the first argument passed to the function.

### Positional Parameters

Bash provides special variables to access function arguments.

| Parameter | Description |
|---|---|
| `$1` | First argument |
| `$2` | Second argument |
| `$3` | Third argument |
| `${10}` | Tenth argument |
| `$#` | Number of arguments |
| `$@` | All arguments |
| `$*` | All arguments, with different expansion behavior |

Example:

```bash
#!/bin/bash

user_info() {
    echo "Name: $1"
    echo "Age: $2"
    echo "City: $3"
}

user_info "Taha" 22 "Muzaffargarh"
```

Output:

```text
Name: Taha
Age: 22
City: Muzaffargarh
```

### Important Distinction

Inside a function, positional parameters refer to the arguments passed to that function.

Outside a function, they normally refer to the script's command-line arguments.

---

## 5. Working with All Function Arguments

Bash provides `$@` and `$*` to access all arguments passed to a function.

Example:

```bash
#!/bin/bash

show_arguments() {
    echo "All arguments: $@"
    echo "Total arguments: $#"
}

show_arguments "Java" "Bash" "Go" "Python"
```

Output:

```text
All arguments: Java Bash Go Python
Total arguments: 4
```

For reliable argument processing, especially when values contain spaces, use:

```bash
for argument in "$@"
do
    echo "$argument"
done
```

The quoted form `"${@}"` or `"$@"` preserves each argument as a separate word.

---

## 6. Return Values and Exit Statuses

One important concept in Bash functions is understanding how functions communicate their execution results.

Bash functions can set an exit status using the `return` statement.

The return status is an integer between 0 and 255.

- `0` indicates success.
- A non-zero value indicates failure or another condition.

Example:

```bash
#!/bin/bash

check_number() {

    if [ "$1" -gt 10 ]; then
        return 0
    else
        return 1
    fi

}

check_number 15

echo $?
```

Output:

```text
0
```

### Understanding `$?`

`$?` contains the exit status of the most recently executed command.

It can be used to determine whether a function completed successfully.

Example:

```bash
check_number 5

if [ $? -eq 0 ]; then
    echo "Condition successful"
else
    echo "Condition unsuccessful"
fi
```

**Important:** Capture `$?` immediately after the function call because another command can overwrite it.

A cleaner approach is:

```bash
if check_number 15; then
    echo "Number is greater than 10"
else
    echo "Number is not greater than 10"
fi
```

---

## 7. Returning Actual Data Using Echo

The `return` statement is not intended for returning arbitrary strings or large numerical results.

For actual data, a common approach is to produce output using `echo` and capture it through command substitution.

Example:

```bash
#!/bin/bash

add_numbers() {
    echo $(($1 + $2))
}

result=$(add_numbers 10 20)

echo "Result: $result"
```

Output:

```text
Result: 30
```

### Understanding Command Substitution

The syntax:

```bash
result=$(add_numbers 10 20)
```

Executes the function and captures its standard output into the variable `result`.

This approach is useful when a function needs to calculate and provide data to another part of a script.

---

## 8. Local and Global Variables

Variable scope determines where a variable can be accessed.

In Bash, variables declared inside functions are generally global unless explicitly declared as local.

### Global Variables

Example:

```bash
#!/bin/bash

my_function() {
    name="Taha"
}

my_function

echo "$name"
```

Output:

```text
Taha
```

The variable remains accessible outside the function.

### Local Variables

The `local` keyword creates a variable whose scope is limited to the function and its dynamically nested function calls.

Example:

```bash
#!/bin/bash

my_function() {
    local name="Taha"
    echo "$name"
}

my_function

echo "$name"
```

The name variable is not available after the function finishes, assuming no global variable with that name already exists.

### Why Use Local Variables?

- Prevent unintended changes to global variables.
- Avoid naming conflicts.
- Improve function isolation.
- Make code easier to maintain.
- Reduce unexpected behavior in larger scripts.

---

## 9. Functions with Conditional Statements

Functions can contain conditional statements to implement decision-making logic.

Example:

```bash
#!/bin/bash

check_age() {

    if [ "$1" -ge 18 ]; then
        echo "Eligible to vote"
    else
        echo "Not eligible to vote"
    fi

}

check_age 22
check_age 15
```

Output:

```text
Eligible to vote
Not eligible to vote
```

This demonstrates how functions can encapsulate decision-making logic and reuse it with different inputs.

---

## 10. Functions with Loops

Loops can be placed inside functions to perform repetitive operations.

Example:

```bash
#!/bin/bash

count_numbers() {

    for number in {1..5}
    do
        echo "$number"
    done

}

count_numbers
```

Output:

```text
1
2
3
4
5
```

This combination is especially useful in automation scripts where the same operation must be performed repeatedly.

---

## 11. Practical Example: System Information Script

This example combines multiple functions to create a simple system-information script.

```bash
#!/bin/bash

show_date() {
    echo "Current Date: $(date)"
}

show_user() {
    echo "Current User: $(whoami)"
}

show_directory() {
    echo "Current Directory: $(pwd)"
}

show_system() {
    echo "System Information: $(uname -a)"
}

show_date
show_user
show_directory
show_system
```

### Concepts Applied

| Function | Purpose |
|---|---|
| `show_date()` | Displays current date and time |
| `show_user()` | Displays the current user |
| `show_directory()` | Displays the current working directory |
| `show_system()` | Displays system information |

Instead of writing one large block of commands, we divide the script into smaller logical units.

This approach is known as **Modular Programming**.

---

## 12. Practical Applications of Functions in DevOps

Functions are widely used in Linux administration and DevOps automation.

Some common applications include:

### Docker Automation

```bash
start_container() {
    docker start "$1"
}
```

### Service Management

```bash
check_service() {
    systemctl status "$1"
}
```

### Directory Management

```bash
create_directory() {
    mkdir -p "$1"
}
```

### Backup Automation

```bash
create_backup() {
    tar -czf "$1.tar.gz" "$1"
}
```

These examples demonstrate how functions can encapsulate frequently used administrative operations.

---

## 13. Best Practices for Writing Bash Functions

1. Use meaningful function names that describe their purpose.
2. Keep each function responsible for a specific task.
3. Avoid unnecessary code duplication.
4. Use local variables wherever appropriate.
5. Pass required information through function arguments.
6. Quote variables to prevent word-splitting and glob-expansion problems.
7. Use `return` for exit statuses rather than arbitrary data.
8. Use standard output and command substitution when actual data needs to be captured.
9. Define functions before calling them in a script.
10. Keep functions small, readable, and easy to maintain.

---

## Practical Exercises

The following exercises were used to strengthen understanding of Bash functions.

| No. | Exercise | Concepts Practiced |
|---|---|---|
| 1 | Create a function that prints your name, university, and degree. | Function declaration and execution |
| 2 | Create a function that accepts two numbers and prints their multiplication. | Function arguments and arithmetic |
| 3 | Create a function that checks whether a number is even or odd. | Functions and conditional statements |
| 4 | Create a function that prints a multiplication table from 1 to 10. | Functions and loops |
| 5 | Create a calculator using separate functions for addition, subtraction, multiplication, and division. | Modular programming |
| 6 | Create a function that accepts multiple names and displays them. | Positional parameters |
| 7 | Create a function that checks whether a directory exists. | Functions and file tests |
| 8 | Create a function that displays system information. | Command execution and functions |

---

## Key Takeaways

After completing this lesson, I developed an understanding of how functions improve the structure and reusability of Bash scripts.

The most important concepts include:

- Functions provide reusable blocks of code.
- Function definitions and function calls are different operations.
- Arguments allow functions to process dynamic input.
- Positional parameters provide access to passed arguments.
- `$#` counts arguments, while `$@` accesses all arguments.
- `return` sets a function's exit status.
- `echo` and command substitution can be used to produce and capture actual data.
- `local` controls variable scope.
- Functions can work together with loops and conditional statements.
- Modular programming makes complex automation scripts easier to manage.

---

## Learning Journey Progress

| Lesson | Topic | Status |
|---|---|---|
| Lesson 1 | Introduction to Bash Scripting | Completed |
| Lesson 2 | Script Execution | Completed |
| Lesson 3 | Variables and User Input | Completed |
| Lesson 4 | Working with Variables | Completed |
| Lesson 5 | Conditional Statements | Completed |
| Lesson 6 | Functions | Completed |

---

## What's Next?

The next step in this learning journey is to explore **Arrays in Bash Scripting**.

Arrays will introduce another important way of organizing data by allowing multiple values to be stored and managed under a single variable name.

Combining arrays with functions, loops, and conditional statements will help build more powerful and practical automation scripts.

---

**Repository:** [bash-learning-journey](https://github.com/tahashafiq175/bash-learning-journey)

**Learning Focus:** Linux | Bash Scripting | Functions | Modular Programming | DevOps Automation

**Author:** Taha Shafiq
