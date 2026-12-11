# Bash Scripting – Part 02
## Creating and Executing Bash Scripts

![Bash](https://img.shields.io/badge/Shell-Bash-121011?style=for-the-badge&logo=gnubash&logoColor=white)
![Linux](https://img.shields.io/badge/Platform-Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black)
![Level](https://img.shields.io/badge/Level-Beginner-16A34A?style=for-the-badge)
![DevOps](https://img.shields.io/badge/Focus-DevOps%20Automation-2563EB?style=for-the-badge)

Welcome to **Part 02 of my Bash Scripting Learning Series**.

In this lesson, I explored how to write Bash commands inside a script file and execute them as an automated sequence of instructions.

Previously, I learned the fundamentals of the Linux terminal, filesystem navigation, and basic Linux commands. Now, I am taking the next step towards automating repetitive tasks using Bash scripting.

---

## 1. Learning Objectives

By completing this lesson, I learned:

- What Bash scripting is.
- What `.sh` files are and why they are used.
- How to create and edit Bash scripts.
- Understanding the Shebang (`#!/bin/bash`).
- How the Bash interpreter executes commands.
- How to execute scripts using the Bash interpreter.
- How to execute scripts directly.
- Understanding Linux file permissions.
- How to use `chmod +x` to grant executable permission.
- How to automate repetitive tasks using Bash scripts.

---

## 2. What is Bash Scripting?

Bash scripting is the process of writing multiple shell commands inside a file so that Bash can execute them sequentially.

Instead of manually entering commands into the terminal every time, we can write them once in a script and execute the entire sequence whenever needed.

### Without Bash Scripting

```bash
mkdir projects
cd projects
touch app.txt
echo "Hello DevOps" > app.txt
cat app.txt
```

### With Bash Scripting

```bash
#!/bin/bash

mkdir projects
cd projects
touch app.txt
echo "Hello DevOps" > app.txt
cat app.txt
```

Now, all commands are stored in a single script file and can be executed together.

---

## 3. Understanding `.sh` Files

A `.sh` file is a commonly used file extension for shell scripts.

Examples:

```text
setup.sh
backup.sh
deployment.sh
monitoring.sh
```

The `.sh` extension is a naming convention, not a requirement imposed by Bash.

Bash can execute scripts without this extension as well.

---

## 4. Creating Your First Bash Script

### Step 01 – Create a Working Directory

```bash
mkdir -p ~/bash-learning/lesson-02
```

### Step 02 – Navigate into the Directory

```bash
cd ~/bash-learning/lesson-02
```

### Step 03 – Create a Script File

```bash
touch first-script.sh
```

### Step 04 – Open the File Using Nano

```bash
nano first-script.sh
```

### Step 05 – Write Your First Bash Script

```bash
#!/bin/bash

echo "Hello Taha!"
echo "Welcome to Bash Scripting."
echo "I am learning DevOps."
```

Save the file using:

- `CTRL + O` – Save
- `Enter` – Confirm filename
- `CTRL + X` – Exit Nano

---

## 5. Understanding the Shebang

The first line of a Bash script is commonly:

```bash
#!/bin/bash
```

This is called the **Shebang**.

It specifies the interpreter that should execute the script when it is launched directly.

| Component | Meaning |
|---|---|
| `#!` | Interpreter directive |
| `/bin/bash` | Location of the Bash interpreter |

### How Does It Work?

When we execute a script directly, the operating system reads its shebang and uses the specified interpreter.

```text
        User executes script
                |
                v
       ./first-script.sh
                |
                v
      Operating System reads
             shebang
                |
                v
          #!/bin/bash
                |
                v
       Bash Interpreter starts
                |
                v
       Commands execute one
            by one
                |
                v
          Output appears
```

**Important:** When we explicitly execute `bash first-script.sh`, we have already specified the interpreter, so the shebang is not needed to select it.

---

## 6. Executing Bash Scripts

There are two common ways to execute Bash scripts.

### Method 01 – Using the Bash Interpreter

```bash
bash first-script.sh
```

What happens?

1. Bash interpreter starts.
2. Bash opens the specified script.
3. Bash reads the commands.
4. Commands execute sequentially.

No executable permission is required for this method, provided the file is readable.

### Method 02 – Direct Execution

```bash
./first-script.sh
```

You might encounter:

```text
Permission denied
```

Why?

Because Linux checks file permissions before allowing direct execution.

A newly created script does not necessarily have executable permission.

We need to grant it.

---

## 7. Understanding chmod +x

The `chmod` command is used to change file permissions.

Syntax:

```bash
chmod +x filename
```

Example:

```bash
chmod +x first-script.sh
```

| Component | Meaning |
|---|---|
| `chmod` | Change file permissions |
| `+x` | Add execute permission |
| `first-script.sh` | Target file |

Now execute:

```bash
./first-script.sh
```

The script should execute successfully.

### Inspecting File Permissions

Use:

```bash
ls -l first-script.sh
```

Example:

```text
-rwxr-xr-x 1 taha taha 100 Nov 26 first-script.sh
```

The `x` characters represent executable permissions.

### Important Permission Symbols

| Symbol | Meaning |
|---|---|
| `r` | Read |
| `w` | Write |
| `x` | Execute |
| `-` | Permission not granted |

Linux permissions are divided into three categories:

- Owner
- Group
- Others

---

## 8. Practical Project – Automated Project Setup

### Objective

Create a Bash script that automatically generates a project directory structure.

Instead of manually creating multiple folders and files, we can automate the entire process.

### Source Code

Create:

```bash
nano project-setup.sh
```

Write:

```bash
#!/bin/bash

echo "Starting project setup..."

mkdir -p my-project/src
mkdir -p my-project/logs
mkdir -p my-project/config

touch my-project/src/app.txt
touch my-project/logs/application.log
touch my-project/config/application.conf

echo "Project setup completed!"

ls -R my-project
```

### Execute the Script

```bash
chmod +x project-setup.sh

./project-setup.sh
```

### Expected Directory Structure

```text
my-project/
│
├── src/
│   └── app.txt
│
├── logs/
│   └── application.log
│
└── config/
    └── application.conf
```

### What Did We Automate?

- Created the main project directory.
- Created source, logs, and configuration directories.
- Generated files inside each directory.
- Displayed the resulting directory structure.

This is a simple example of how Bash can automate repetitive Linux operations.

---

## 9. Important Commands

| Command | Purpose |
|---|---|
| `mkdir -p directory` | Create directories |
| `cd directory` | Navigate into a directory |
| `touch file.sh` | Create a file |
| `nano file.sh` | Edit a script |
| `cat file.sh` | Display file contents |
| `bash file.sh` | Execute using Bash |
| `chmod +x file.sh` | Add executable permission |
| `./file.sh` | Execute directly |
| `ls -l` | Inspect file permissions |
| `ls -R` | Display directory contents recursively |

---

## 10. Hands-on Practice

### Task 01 – Create Your First Script

Create a script named:

```text
devops-intro.sh
```

Add the following commands:

```bash
#!/bin/bash

echo "Welcome to DevOps!"
echo "Learning Bash Scripting."
echo "My first automation script."

pwd
date
whoami
```

### Task 02 – Execute in Both Ways

```bash
bash devops-intro.sh
```

Then:

```bash
chmod +x devops-intro.sh
./devops-intro.sh
```

### Task 03 – Inspect Permissions

```bash
ls -l devops-intro.sh
```

Observe the difference before and after granting executable permission.

---

## 11. Important Concepts to Remember

| Concept | Explanation |
|---|---|
| Bash Script | File containing shell commands |
| `.sh` | Common shell script extension |
| Shebang | Specifies the interpreter for direct execution |
| Bash Interpreter | Reads and executes Bash commands |
| `chmod` | Changes file permissions |
| Execute Permission | Allows a file to be executed directly |
| `./` | Executes a file relative to the current directory |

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

My objective is to build strong Bash scripting fundamentals and gradually apply them to real-world DevOps engineering tasks.

Bash scripting will play an important role in my journey towards:

- Linux System Administration
- Docker Automation
- Kubernetes Operations
- CI/CD Pipelines
- Infrastructure Automation
- Server Monitoring
- DevOps and Platform Engineering

**Learning step by step. Automating one task at a time. Building towards DevOps and Platform Engineering.**

---

**Learning Series:** Bash Scripting  
**Part:** 02 – Creating and Executing Bash Scripts  
**Environment:** Ubuntu on WSL  
**Language:** Bash  
**Focus:** Linux Automation & DevOps
