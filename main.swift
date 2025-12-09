//
//  main.swift
//  arcane-student-journal
//
//  Created by Nikita on 03/12/2025.
//


import Foundation


var listOfStudents: [Student] = []


/* They tupe a number, press Enter and my program does the action. This runs in a loop until they choose 0 (Exit
 */
while true {
    
    
    print("=== Arcane Student Journal ===")
    print("1. Add new student")
    print("2. Add grade to a student")
    print("3. Show all students")
    print("4. Show student details")
    print("5. Show best student")
    print("0. Exit")
    print("Choose an option: ", terminator: "")
    
    
    if let firstInput = readLine() {
        if let option:Int = Int(firstInput) {
            switch option {
                
            case 1:
                while true {
                    print("Please provide the student name (press 0 to quit): ", terminator: "")
                    let nameStudent = readLine() ?? ""
                    if nameStudent == "0" {
                        break
                    } else {
                        let addedStudent = addStudent(name: nameStudent)
                        listOfStudents.append(addedStudent)
                    }
                }
                
            case 2:
                print("Please insert for which student you want to insert grades: ", terminator: "")
                let changeGradeForStudent = readLine() ?? ""
                print("                      ")
                while true {
                    print("Please provide student grade (type \"exit\" to exit):", terminator: " ")
                    let newGrade = readLine() ?? ""
                    if newGrade == "exit" {
                        break
                    } else {
                        if let addedGrade: Double = Double(newGrade) {
                            let flag = addGrade(name: changeGradeForStudent, grade: addedGrade)
                            if flag == true {
                                print("Grade successfully added!")
                            } else {
                                print("Grade failed to add")
                            }
                        }
                        
                    }
                }
            case 3:
                print("Here is the list of the students")
                print("                      ")
                for student in listOfStudents {
                    print(" - \(student.studentName)")
                }
                print("                             ")
                
            case 4:
                print("Please specify full Student Name:", terminator: " ")
                let userInput = readLine()
                let info = displayInfo(name: userInput)
                print(info)
            case 5:
                print("This is our best student")
                let bestStudent = bestStudent()
                print(bestStudent)
                print("                      ")
            case 0:
                exit(1)
            default:
                print("You didn't choose any of the options")
                print("                      ")
            }
        }
    } else {
        print("Incorrect input")
    }
}
