
#!/bin/bash

FILE="students.txt"
LOG="logs.txt"

touch "$FILE" "$LOG"

log_action() {
    echo "$(date '+%d-%m-%Y %H:%M:%S') - $1" >> "$LOG"
}

get_number() {
    local value

    while true
    do
        read -r -p "$1" value

        if [[ "$value" =~ ^[0-9]+$ ]]; then
            REPLY="$value"
            return
        else
            echo "Only numbers (0-9) are allowed!"
        fi
    done
}

get_text() {
    local value

    while true
    do
        read -r -p "$1" value

        if [[ "$value" =~ ^[a-zA-Z\ ]+$ && "$value" =~ [a-zA-Z] ]]; then
            REPLY=$(echo "$value" | tr '[:lower:]' '[:upper:]')
            return
        else
            echo "Only alphabets are allowed!"
        fi
    done
}

add_student() {
    get_number "Enter Roll Number: "
    roll="$REPLY"

    if awk -F'|' -v r="$roll" '$1==r {found=1} END {exit !found}' "$FILE"; then
        echo "Student already exists!"
        return
    fi

    get_text "Enter Name: "
    name="$REPLY"

    get_number "Enter Age: "
    age="$REPLY"

    get_text "Enter Stream: "
    stream="$REPLY"

    get_text "Enter Section: "
    section="$REPLY"

    echo "$roll|$name|$age|$stream|$section" >> "$FILE"

    echo "Student added successfully!"
    log_action "Added student $roll"
}

search_student() {
    while true
    do
        echo ""
        echo "========== SEARCH STUDENT =========="
        echo "1. Search by Roll Number"
        echo "2. Search by Name"
        echo "3. Search by Stream"
        echo "4. Search by Section"
        echo "5. Back to Main Menu"
        echo "===================================="

        read -r -p "Enter your choice: " choice

        case $choice in
            1)
                get_number "Enter Roll Number: "
                value="$REPLY"
                field=1
                ;;
            2)
                get_text "Enter Name: "
                value="$REPLY"
                field=2
                ;;
            3)
                get_text "Enter Stream: "
                value="$REPLY"
                field=4
                ;;
            4)
                get_text "Enter Section: "
                value="$REPLY"
                field=5
                ;;
            5)
                return
                ;;
            *)
                echo "Invalid choice!"
                continue
                ;;
        esac

        awk -F'|' -v v="$value" -v f="$field" '
        {
            if (f==2) {
                match_found = index(toupper($2),toupper(v)) > 0
            }
            else {
                match_found = toupper($f)==toupper(v)
            }

            if (match_found) {
                printf "\nRoll Number: %s\nName: %s\nAge: %s\nStream: %s\nSection: %s\n",$1,$2,$3,$4,$5
                found=1
            }
        }
        END {
            if (!found) print "Student not found!"
        }' "$FILE"
    done
}

display_students() {
    if [ ! -s "$FILE" ]; then
        echo "No student records found!"
        return
    fi

    printf "\n%-12s %-20s %-8s %-15s %-10s\n" "Roll No" "Name" "Age" "Stream" "Section"
    echo "--------------------------------------------------------------------------"

    awk -F'|' '{
        printf "%-12s %-20s %-8s %-15s %-10s\n",$1,$2,$3,$4,$5
    }' "$FILE"
}

modify_student() {
    get_number "Enter Roll Number to modify: "
    roll="$REPLY"

    if ! awk -F'|' -v r="$roll" '$1==r {found=1} END {exit !found}' "$FILE"; then
        echo "Student not found!"
        return
    fi

    awk -F'|' -v r="$roll" '$1==r {
        print "\nCurrent Name:",$2
        print "Current Age:",$3
        print "Current Stream:",$4
        print "Current Section:",$5
    }' "$FILE"

    get_text "Enter New Name: "
    name="$REPLY"

    get_number "Enter New Age: "
    age="$REPLY"

    get_text "Enter New Stream: "
    stream="$REPLY"

    get_text "Enter New Section: "
    section="$REPLY"

    awk -F'|' -v r="$roll" -v n="$name" -v a="$age" -v s="$stream" -v c="$section" '
    BEGIN {OFS="|"}
    $1==r {$2=n; $3=a; $4=s; $5=c}
    {print}
    ' "$FILE" > temp.txt

    mv temp.txt "$FILE"

    echo "Record updated successfully!"
    log_action "Modified student $roll"
}

delete_student() {
    get_number "Enter Roll Number to delete: "
    roll="$REPLY"

    if ! awk -F'|' -v r="$roll" '$1==r {found=1} END {exit !found}' "$FILE"; then
        echo "Student not found!"
        return
    fi

    awk -F'|' -v r="$roll" '$1!=r' "$FILE" > temp.txt

    mv temp.txt "$FILE"

    echo "Record deleted successfully!"
    log_action "Deleted student $roll"
}

while true
do
    echo ""
    echo "======================================"
    echo "   STUDENT RECORD MANAGEMENT SYSTEM"
    echo "======================================"
    echo "1. Add Student"
    echo "2. Search Student"
    echo "3. Display All Students"
    echo "4. Modify Student"
    echo "5. Delete Student"
    echo "6. Exit"
    echo "======================================"

    read -r -p "Enter your choice: " choice

    case $choice in
        1) add_student ;;
        2) search_student ;;
        3) display_students ;;
        4) modify_student ;;
        5) delete_student ;;
        6)
            echo "Thank you for using Student Record Management System!"
            exit 0
            ;;
        *)
            echo "Invalid choice! Try again."
            ;;
    esac
done
