//
//  JournalManager.swift
//  arcane-student-journal
//
//  Created by Nikita on 03/12/2025.
//

func addStudent(name: String) -> Student {
    let student = Student(studentName: name)
    return student
}


func addGrade(name: String, grade: Double) -> Bool {
    for (index,_) in listOfStudents.enumerated() {
        if listOfStudents[index].studentName == name {
            listOfStudents[index].studentGrade.append(grade)
            return true
        }
    }
    return false
}


func displayInfo(name:String?) -> String {
    guard let unwrapped = name else {
        return "No name provided"
    }
    guard let index = listOfStudents.firstIndex(where: {$0.studentName == unwrapped}) else {
        return "No student found"
    }
    
    let student = listOfStudents[index]
    
    guard student.studentGrade.isEmpty else{
            
    let average = calculateAverage(arGrades:student.studentGrade)
    let grades = student.studentGrade
    let stName = student.studentName
            
    let desiredName = "Student Name: \(stName) \n"
    let desiredGrades = "Grades: \(grades) \n"
    let studentAverage = "Average: \(average) \n"
        
    return desiredName + desiredGrades + studentAverage
    }
    
    return "Student doesn't have any grades"
}


func calculateAverage(arGrades: [Double]) -> Double {
    let sumArray = arGrades.reduce(0, +)
    let countArray = arGrades.count
    let average = sumArray / Double(countArray)
    return average
}


func bestStudent() -> String {
    if listOfStudents.isEmpty{
        return "No students"
    }
    
    var bestAverage: Double? = nil
    var bestStudent: String? = nil
    // 1. go through all students
    for student in listOfStudents {
        // work with student here
        if student.studentGrade.isEmpty {
            continue
        }
        let average = calculateAverage(arGrades: student.studentGrade)
        if bestAverage == nil || average > bestAverage! {
            bestAverage = average
            bestStudent = student.studentName
        }
    }
    guard let finalBestAverage = bestAverage else {
        return "No students with grades"
    }
    return "Best Student: \(bestStudent!)\n Average: \(finalBestAverage)"
}
