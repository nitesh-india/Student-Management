# STUDENT RECORD MANAGEMENT SYSTEM

## 1. Introduction

The Student Record Management System is a menu-driven application developed using Bash Shell Scripting in Linux. It helps manage student information through a simple command-line interface.

The system stores student records in a text file and allows users to add, search, display, modify and delete student details.

## 2. Objectives

- To manage student records digitally.
- To reduce manual record management.
- To perform searching and updating easily.
- To understand Linux Shell Scripting.
- To learn file handling and input validation.

## 3. Technologies Used

- Operating System: Linux (Kali Linux / Ubuntu)
- Programming Language: Bash Shell Scripting
- Data Storage: Text Files
- Text Editor: Nano
- Terminal: Linux Terminal / Google Cloud Shell

## 4. Project Features

1. **Add Student:** Add new student information.
2. **Search Student:** Search records using Roll Number, Name, Stream or Section.
3. **Display Students:** Display all stored student records.
4. **Modify Student:** Update existing student information.
5. **Delete Student:** Remove a student record.
6. **Activity Logs:** Maintain a record of add, modify and delete operations.
7. **Input Validation:** Accept only numbers for Roll Number and Age, and alphabets for Name, Stream and Section.
8. **Automatic Uppercase:** Convert alphabetic input into uppercase automatically.
9. **Case-Insensitive Search:** Search student records without considering uppercase or lowercase differences.
10. **Length Validation:** Restrict input length to maintain proper data formatting.

## 5. Student Information Fields

The system maintains the following information:

- Roll Number
- Name
- Age
- Stream
- Section

## 6. Project Folder Structure

```text
Student_Record_Management/
│
├── student_management.sh
├── students.txt
├── logs.txt
└── README.md
```

**File Description:**

- `student_management.sh` – Main Bash program.
- `students.txt` – Stores student records.
- `logs.txt` – Stores activity history.
- `README.md` – Project documentation.

## 7. Input Validation Rules

| Field | Allowed Input | Maximum Length |
|---|---|---|
| Roll Number | Numbers only | 10 digits |
| Name | Alphabets and spaces | 30 characters |
| Age | Numbers only | 2 digits |
| Stream | Alphabets and spaces | 15 characters |
| Section | Alphabets and spaces | 5 characters |

All alphabetic entries are automatically converted into uppercase before storing.

## 8. How to Run the Project

**Step 1: Create the project directory**

```bash
mkdir Student_Record_Management
cd Student_Record_Management
```

**Step 2: Create the shell script**

```bash
nano student_management.sh
```

Paste the project code and save the file.

**Step 3: Give execution permission**

```bash
chmod +x student_management.sh
```

**Step 4: Run the application**

```bash
./student_management.sh
```

## 9. Main Menu

```text
======================================
   STUDENT RECORD MANAGEMENT SYSTEM
======================================
1. Add Student
2. Search Student
3. Display All Students
4. Modify Student
5. Delete Student
6. Exit
======================================
Enter your choice:
```

## 10. Storage Format

Student records are stored in `students.txt` using the pipe (|) separator.

Example:

```text
10|NITESH MISHRA|20|CSE|D
11|RAHUL KUMAR|21|ECE|A
12|AMIT SHARMA|22|IT|B
```

## 11. Operating System Concepts Used

- Shell Scripting
- File Handling
- File Management
- Process Execution
- Command Interpretation
- File Permissions
- Input and Output Operations

## 12. Advantages

- Simple and easy to use.
- Reduces manual work.
- Provides quick searching.
- Stores records permanently in files.
- Supports easy modification and deletion.
- Validates user input.

## 13. Limitations

- The system uses text files instead of a database.
- It does not provide multi-user access control.
- It works through a command-line interface.
- It does not include password-based authentication.

## 14. Future Scope

- Add student email and contact details.
- Introduce password-based login.
- Integrate a database for storage.
- Generate student reports.
- Develop a graphical user interface.

## 15. Conclusion

The Student Record Management System demonstrates the practical use of Bash Shell Scripting and file handling in Linux. It provides an easy way to add, search, display, modify and delete student records. This project helps understand important Operating System concepts and basic automation using shell scripts.

---

**Project Type:** Operating System Mini Project  
**Project Name:** Student Record Management System  
**Language:** Bash Shell Scripting  
**Platform:** Linux
