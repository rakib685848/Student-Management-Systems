import 'dart:io';

void main() {
  // Main list to store student data
  List students = [];

  while (true) {
    print("\n--- Student System ---");
    print("1. Add Student");
    print("2. Update Student");
    print("3. Delete Student");
    print("4. Show All Students");
    print("5. Exit");

    stdout.write("Pick an option: ");
    String? choice = stdin.readLineSync();

    // 1. ADD: Adding a new student
    if (choice == '1') {
      stdout.write("Enter ID: ");
      String id = stdin.readLineSync()!;

      stdout.write("Enter Name: ");
      String name = stdin.readLineSync()!;

      stdout.write("Enter GPA: ");
      String gpa = stdin.readLineSync()!;

      // Putting data into a small list then adding to the main list
      students.add([id, name, gpa]);
      print("Success! Student added.");
    }

    // 2. UPDATE: Searching ID and changing details
    else if (choice == '2') {
      stdout.write("Enter ID to update: ");
      String id = stdin.readLineSync()!;
      bool isFound = false;

      for (int i = 0; i < students.length; i++) {
        if (students[i][0] == id) {
          isFound = true;
          
          stdout.write("Enter New Name: ");
          students[i][1] = stdin.readLineSync()!;

          stdout.write("Enter New GPA: ");
          students[i][2] = stdin.readLineSync()!;

          print("Done! Information updated.");
          break; 
        }
      }
      
      if (isFound == false) {
        print("Sorry, ID not found!");
      }
    }

    // 3. DELETE: Removing a student from the list
    else if (choice == '3') {
      stdout.write("Enter ID to delete: ");
      String id = stdin.readLineSync()!;

      int oldLength = students.length;
      students.removeWhere((item) => item[0] == id);

      if (students.length < oldLength) {
        print("Record deleted successfully.");
      } else {
        print("Error: Could not find that ID.");
      }
    }

    // 4. SHOW: Printing the whole list
    else if (choice == '4') {
      if (students.isEmpty) {
        print("The list is empty right now.");
      } else {
        print("\n--- All Students ---");
        for (var s in students) {
          print("ID: ${s[0]} | Name: ${s[1]} | GPA: ${s[2]}");
        }
      }
    }

    // 5. EXIT: Stop the program
    else if (choice == '5') {
      print("Exiting... Goodbye!");
      break;
    }

    // Wrong input handling
    else {
      print("Wrong choice! Try 1 to 5.");
    }
  }
}