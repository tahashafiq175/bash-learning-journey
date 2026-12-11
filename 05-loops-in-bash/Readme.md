# Bash Scripting Learning Journey – Lesson 5

## Loops and Iterations in Bash Scripting

Welcome to **Lesson 5
** of my Bash Scripting Learning Journey!

In this lesson, I explored one of the fundamental concepts of programming and automation: **Loops and Iterations**.

Loops allow us to execute a block of commands repeatedly without writing the same instructions multiple times. They make scripts more efficient, reusable, scalable, and suitable for automating repetitive tasks.

The primary objective of this lesson was to understand how Bash controls repetitive execution, how loop conditions work, and how to apply loops to practical Linux system administration and DevOps scenarios.

---

## Learning Objectives

By completing this lesson, I learned how to:

- Understand the concepts of loops and iterations.
- Implement different types of loops in Bash.
- Iterate over numerical sequences, strings, and files.
- Use conditions to control repetitive execution.
- Understand initialization, condition checking, and counter updates.
- Control loop execution using `break` and `continue`.
- Implement nested loops.
- Build practical automation scripts using loops.
- Apply looping concepts to Linux administration and DevOps workflows.

---

## 1. Introduction to Loops and Iterations

A loop is a programming control structure that executes a block of instructions repeatedly based on a predefined sequence or condition.

An iteration represents one complete execution of the loop body.

Instead of manually writing the same commands multiple times, we can define instructions once and allow Bash to execute them repeatedly.

**Example:**

```bash
#!/bin/bash

for number in 1 2 3 4 5
do
    echo "Number: $number"
done
```

In this example:

- `for` initiates the loop.
- `number` is the loop variable.
- `in` introduces the sequence.
- `do` starts the loop body.
- `done` terminates the loop.

The loop executes five iterations, printing one number during each iteration.

---

## 2. Types of Loops in Bash

Bash provides three primary looping structures:

| Loop    | Purpose                                           |
| ------- | ------------------------------------------------- |
| `for`   | Iterates over a sequence or collection of values. |
| `while` | Repeats execution while a condition remains true. |
| `until` | Repeats execution until a condition becomes true. |

### A. For Loop

The `for` loop is useful when working with predefined sequences, lists, strings, and files.

**Basic Syntax:**

```bash
for variable in list
do
    commands
done
```

**Example 1: Iterating over numbers**

```bash
#!/bin/bash

for number in 1 2 3 4 5
do
    echo "Number: $number"
done
```

**Example 2: Iterating over strings**

```bash
#!/bin/bash

for service in Docker Kubernetes Terraform Jenkins
do
    echo "Learning: $service"
done
```

**Example 3: Iterating over files**

```bash
#!/bin/bash

for file in *.txt
do
    echo "Found file: $file"
done
```

**Example 4: Using brace expansion**

```bash
#!/bin/bash

for number in {1..10}
do
    echo "$number"
done
```

**Example 5: Using increments**

```bash
#!/bin/bash

for number in {1..10..2}
do
    echo "$number"
done
```

This generates the sequence 1, 3, 5, 7, 9.

**Example 6: C-style for loop**

Bash also supports a C-style loop structure, similar to those found in languages such as C and Java.

```bash
#!/bin/bash

for ((i=1; i<=5; i++))
do
    echo "$i"
done
```

The three expressions represent:

- Initialization: `i=1`
- Condition: `i<=5`
- Update: `i++`

The loop continues while the specified condition evaluates to true.

### B. While Loop

A `while` loop executes commands as long as its condition remains true.

**Basic Syntax:**

```bash
while [ condition ]
do
    commands
done
```

**Example:**

```bash
#!/bin/bash

counter=1

while [ "$counter" -le 5 ]
do
    echo "Iteration: $counter"

    counter=$((counter + 1))
done
```

Important concepts:

- The loop condition is evaluated before each iteration.
- `-le` means less than or equal to.
- `$(( ))` performs arithmetic expansion.
- The counter is incremented after every iteration.

**Practical Example: Password Validation**

```bash
#!/bin/bash

password=""

while [ "$password" != "linux123" ]
do
    read -p "Enter password: " password
done

echo "Access granted!"
```

The loop continues until the entered password matches the expected value.

### C. Until Loop

An `until` loop works logically opposite to a `while` loop.

It continues executing while its condition is false and terminates when the condition becomes true.

**Basic Syntax:**

```bash
until [ condition ]
do
    commands
done
```

**Example:**

```bash
#!/bin/bash

counter=1

until [ "$counter" -gt 5 ]
do
    echo "Iteration: $counter"

    counter=$((counter + 1))
done
```

Here, `-gt` means greater than.

The loop terminates when the counter becomes greater than 5.

### Comparison: While vs Until

| Feature                 | While Loop              | Until Loop               |
| ----------------------- | ----------------------- | ------------------------ |
| Execution               | While condition is true | While condition is false |
| Termination             | Condition becomes false | Condition becomes true   |
| Initial condition true  | Executes                | Skips                    |
| Initial condition false | Skips                   | Executes                 |

---

## 3. Loop Control Statements

Bash provides control statements that allow us to modify the normal execution of loops.

### A. Break Statement

The `break` statement immediately terminates the current loop.

**Example:**

```bash
#!/bin/bash

for number in {1..10}
do
    if [ "$number" -eq 6 ]
    then
        break
    fi

    echo "$number"
done
```

The loop terminates when the number reaches 6.

### B. Continue Statement

The `continue` statement skips the remaining commands in the current iteration and proceeds to the next iteration.

**Example:**

```bash
#!/bin/bash

for number in {1..5}
do
    if [ "$number" -eq 3 ]
    then
        continue
    fi

    echo "$number"
done
```

The number 3 is skipped, while the remaining numbers are printed.

### Difference Between Break and Continue

| Statement  | Behavior                                                     |
| ---------- | ------------------------------------------------------------ |
| `break`    | Terminates the current loop.                                 |
| `continue` | Skips the current iteration and continues with the next one. |

---

## 4. Nested Loops

A nested loop is a loop placed inside another loop.

The inner loop completes its iterations for every single iteration of the outer loop.

**Example:**

```bash
#!/bin/bash

for i in {1..3}
do
    for j in {1..2}
    do
        echo "i=$i, j=$j"
    done
done
```

The outer loop executes three times, while the inner loop executes twice during each outer iteration.

Total inner loop executions:

`3 × 2 = 6`

Nested loops are useful when working with multidimensional data, structured collections, and repeated combinations of operations.

---

## 5. Practical Applications in Linux and DevOps

Loops are particularly important in Linux system administration and automation because many administrative tasks involve repeating the same operation across multiple resources.

### Example 1: Checking Linux Services

```bash
#!/bin/bash

for service in docker ssh cron
do
    if systemctl is-active --quiet "$service"
    then
        echo "$service is running"
    else
        echo "$service is not running"
    fi
done
```

This script checks the operational status of multiple Linux services.

### Example 2: Creating Multiple Directories

```bash
#!/bin/bash

for directory in logs backups scripts configs
do
    mkdir -p "$directory"
    echo "Created: $directory"
done
```

This automates directory creation without executing separate commands manually.

### Example 3: Continuous Service Monitoring

```bash
#!/bin/bash

while true
do
    if systemctl is-active --quiet docker
    then
        echo "Docker is running"
    else
        echo "Docker is not running"
    fi

    sleep 5
done
```

This script continuously checks Docker's service status at five-second intervals.

### Example 4: Processing Running Docker Containers

```bash
#!/bin/bash

for container in $(docker ps -q)
do
    docker inspect "$container"
done
```

This demonstrates how looping structures can be used to process multiple running Docker containers.

---

## 6. Important Concepts and Commands

| Concept    | Description                                           |
| ---------- | ----------------------------------------------------- |
| `for`      | Iterates over a collection or sequence.               |
| `while`    | Executes while a condition is true.                   |
| `until`    | Executes while a condition is false.                  |
| `do`       | Starts the loop body.                                 |
| `done`     | Terminates the loop body.                             |
| `break`    | Exits the current loop.                               |
| `continue` | Skips the current iteration.                          |
| `sleep`    | Pauses script execution.                              |
| `$(( ))`   | Performs arithmetic expansion.                        |
| `{1..10}`  | Generates a numeric sequence through brace expansion. |
| `i++`      | Increments a counter by one in arithmetic contexts.   |

---

## 7. Practical Exercises and Learning Outcomes

During this lesson, I practiced the following concepts:

- Creating numerical loops.
- Iterating over strings and collections.
- Processing files using wildcard patterns.
- Implementing C-style loops.
- Building condition-controlled loops.
- Working with loop counters and arithmetic operations.
- Implementing `break` and `continue`.
- Creating nested loops.
- Checking Linux service statuses.
- Automating directory creation.
- Implementing continuous service monitoring.
- Processing Docker containers using loops.

### Practical Assignment: System Monitoring Script

The final exercise is to develop a Bash script named `system-monitor.sh`.

**Requirements:**

1. Use a `for` loop to iterate over five Linux services.
2. Check the status of each service using `systemctl`.
3. Display separate messages for running and stopped services.
4. Use a `while` loop to repeat the monitoring process three times.
5. Display the current iteration number during every monitoring cycle.

This assignment combines loops, conditional statements, variables, and Linux commands into one practical automation task.

---

## 8. Key Takeaways

This lesson established a foundation for repetitive execution and automation in Bash scripting.

The most important takeaway is that loops eliminate unnecessary code repetition and allow scripts to process multiple resources efficiently.

Understanding loops is particularly valuable when developing:

- Linux administration scripts.
- Automated backup systems.
- Service monitoring solutions.
- Docker management scripts.
- Kubernetes resource automation.
- CI/CD automation workflows.
- Infrastructure management scripts.

Loops are not simply a programming concept; they are one of the building blocks of practical automation.

---

## Learning Journey Progress

| Lesson   | Topic                            | Status    |
| -------- | -------------------------------- | --------- |
| Lesson 1 | Introduction to Bash Scripting   | Completed |
| Lesson 2 | Script Execution and Permissions | Completed |
| Lesson 3 | Variables and User Input         | Completed |
| Lesson 4 | Variables and Related Concepts   | Completed |
| Lesson 5 | Conditional Statements           | Completed |
| Lesson 6 | Loops and Iterations             | Completed |
| Lesson 7 | Functions in Bash                | Upcoming  |

---

## Repository

**GitHub:** [bash-learning-journey](https://github.com/tahashafiq175/bash-learning-journey)

**Lesson:** 05 – Loops and Iterations

**Commit Message:**

```bash
git add .
git commit -m "Lesson 5: Learn loops and iterations in Bash"
git push origin main
```

---

*Consistency in learning, experimentation through practical implementation, and understanding concepts from first principles are the foundations of becoming a better engineer.*

**Next Lesson: Bash Functions – Building Reusable and Modular Scripts.**
