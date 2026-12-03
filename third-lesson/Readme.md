# Bash Scripting – Part 03
## Variables & User Input

![Bash](https://img.shields.io/badge/Shell-Bash-121011?style=for-the-badge&logo=gnubash&logoColor=white)
![Linux](https://img.shields.io/badge/Platform-Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)
![Level](https://img.shields.io/badge/Level-Beginner-16A34A?style=for-the-badge)
![DevOps](https://img.shields.io/badge/Focus-DevOps%20Automation-2563EB?style=for-the-badge)

Welcome to **Part 03 of my Bash Scripting Learning Series**.

In this lesson, I explored how Bash scripts store information, retrieve variable values, accept user input, and interact dynamically with users.

Previously, I learned how to create and execute Bash scripts. Now, I am moving towards writing dynamic scripts instead of relying on fixed commands.

---

## 1. Learning Objectives

By completing this lesson, I learned:

- What variables are and how they work in Bash.
- How to declare and assign variables.
- How to access variable values using `$`.
- The purpose of curly braces `${variable}`.
- The difference between single and double quotes.
- How to receive user input using `read`.
- How to use `read -p` for interactive prompts.
- Understanding predefined Bash variables.
- Difference between normal shell variables and environment variables.
- How to export variables using `export`.

---

## 2. Bash Variable Declaration

Variables allow us to store information and reuse it throughout a script.

### Syntax

```bash
variable_name=value
```

### Example

```bash
#!/bin/bash

name="Taha"
age=21
course="Bash Scripting"

echo "$name"
echo "$age"
echo "$course"
```

### Important Rule

Bash does not allow spaces around the assignment operator.

```bash
# Correct
name="Taha"

# Incorrect
name = "Taha"
```

---

## 3. Accessing Variables

Use `$` to retrieve the value stored in a variable.

```bash
name="Taha"

echo $name
echo "$name"
echo "${name}"
```

All three commands display:

```text
Taha
```

### Why use curly braces?

Curly braces clearly identify the variable name, particularly when combining variables with other text.

```bash
name="Taha"

echo "${name}Shafiq"
```

Output:

```text
TahaShafiq
```

Without curly braces, Bash may interpret the entire following identifier as a different variable name.

---

## 4. Single Quotes vs Double Quotes

An important distinction in Bash is how quotes handle variable expansion.

### Double Quotes

Variables are expanded inside double quotes.

```bash
name="Taha"

echo "Hello $name"
```

Output:

```text
Hello Taha
```

### Single Quotes

Variables are not expanded inside single quotes.

```bash
name="Taha"

echo 'Hello $name'
```

Output:

```text
Hello $name
```

**Remember:**

- Double quotes allow variable expansion.
- Single quotes preserve literal text.

Best practice: Use double quotes around variable expansions in most everyday scripts.

---

## 5. Taking User Input with `read`

The `read` command allows scripts to accept information from users.

```bash
#!/bin/bash

echo "Enter your name:"

read name

echo "Welcome $name"
```

### Using `read -p`

We can combine the prompt and input operation:

```bash
#!/bin/bash

read -p "Enter your name: " name
read -p "Enter your age: " age

echo "Name: $name"
echo "Age: $age"
```

The script waits for user input and stores the supplied values in the respective variables.

---

## 6. Predefined Bash Variables

Bash provides several useful predefined variables.

| Variable | Description |
|---|---|
| `$0` | Script name or invocation path |
| `$1` | First positional argument |
| `$2` | Second positional argument |
| `$#` | Number of positional arguments |
| `$@` | All positional arguments |
| `$?` | Exit status of the previous command |
| `$$` | Process ID of the current shell |

### Environment Variables

Some commonly available environment variables include:

| Variable | Description |
|---|---|
| `$USER` | Current username |
| `$HOME` | User's home directory |
| `$PATH` | Directories searched for executable commands |
| `$PWD` | Current working directory |

Example:

```bash
echo "$USER"
echo "$HOME"
echo "$PATH"
echo "$PWD"
```

---

## 7. Normal Variables vs Environment Variables

A normal shell variable is available within the shell in which it is defined.

```bash
name="Taha"
```

An exported variable is also made available to child processes through the environment.

```bash
export name="Taha"
```

### Practical Difference

Normal variable:

```bash
name="Taha"

bash -c 'echo "$name"'
```

Exported variable:

```bash
export name="Taha"

bash -c 'echo "$name"'
```

The second example makes the value available to the child Bash process.

This concept is particularly important in DevOps because applications frequently use environment variables for configuration.

Example:

```bash
export DATABASE_HOST="localhost"
export DATABASE_PORT="5432"
```

---

## 8. Practical Project – Interactive DevOps Profile System

### Objective

Build an interactive Bash script that collects user information and generates a formatted profile.

### Source Code

```bash
#!/bin/bash

echo "================================"
echo "     DEVOPS PROFILE SYSTEM"
echo "================================"

read -p "Enter your name: " name
read -p "Enter your university: " university
read -p "Enter your semester: " semester
read -p "Enter your learning goal: " goal

echo ""
echo "========== YOUR PROFILE =========="

echo "Name       : ${name}"
echo "University : ${university}"
echo "Semester   : ${semester}"
echo "Goal       : ${goal}"

echo "=================================="
echo "Profile generated successfully!"
```

### Execution

```bash
chmod +x devops-profile.sh

./devops-profile.sh
```

### Expected Output

```text
================================
     DEVOPS PROFILE SYSTEM
================================
Enter your name: Taha
Enter your university: IUB
Enter your semester: 6
Enter your learning goal: Platform Engineer

========== YOUR PROFILE ==========
Name       : Taha
University : IUB
Semester   : 6
Goal       : Platform Engineer
==================================
Profile generated successfully!
```

---

## 9. Common Mistakes

| Incorrect | Correct |
|---|---|
| `name = "Taha"` | `name="Taha"` |
| `echo name` | `echo "$name"` |
| `echo '$name'` when expecting expansion | `echo "$name"` |
| Forgetting executable permission | `chmod +x script.sh` |
| Using an undefined variable | Assign or read its value first |

---

## 10. Hands-on Practice

### Task 01 – Personal Information

Create a script that asks for:

- Name
- Age
- University
- Degree
- Current semester

Display all collected information in a formatted output.

### Task 02 – Environment Variables

Write a script that displays:

```bash
echo "$USER"
echo "$HOME"
echo "$PWD"
echo "$PATH"
```

### Task 03 – Variable Expansion

Create a variable named `technology` and display:

```text
I am learning Bash Scripting for DevOps.
```

Use variable expansion rather than hardcoding the entire sentence.

---

## 11. Key Takeaways

After completing this lesson, I can:

- Store and retrieve information using Bash variables.
- Dynamically construct output using variable expansion.
- Understand how quotation marks affect variable expansion.
- Collect user input through interactive scripts.
- Access predefined and environment variables.
- Share configuration values with child processes using `export`.

These concepts form the foundation for writing reusable and dynamic automation scripts.

---

## 12. Learning Roadmap

| Part | Topic | Status |
|---|---|---|
| 01 | Linux Terminal Fundamentals | Completed |
| 02 | Creating and Executing Bash Scripts | Completed |
| 03 | Variables and User Input | Completed |
| 04 | Conditional Statements | Upcoming |
| 05 | Comparison and Logical Operators | Upcoming |
| 06 | Loops in Bash | Upcoming |
| 07 | Functions in Bash | Upcoming |
| 08 | Command-Line Arguments | Upcoming |

---

## My Learning Goal

My objective is to develop strong Bash scripting fundamentals and gradually apply them to real-world DevOps engineering tasks.

I will use these skills in areas such as:

- Linux system administration
- Docker automation
- Kubernetes operations
- CI/CD pipelines
- Infrastructure automation
- Monitoring and system health checks

**One lesson at a time. One practical at a time. Building towards DevOps and Platform Engineering.**

---

**Learning Series:** Bash Scripting  
**Part:** 03 – Variables & User Input  
**Environment:** Ubuntu on WSL  
**Language:** Bash  
**Focus:** Linux Automation & DevOps

