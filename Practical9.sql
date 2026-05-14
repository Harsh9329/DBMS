// Connect to Database
use PracticalMongoDB;

// CREATE
db.students.insertOne({ _id: 1, name: "Harshal", age: 20, dept: "IT" });
db.students.insertMany([
  { _id: 2, name: "Shubbu", age: 22, dept: "HR" },
  { _id: 3, name: "Amit", age: 21, dept: "Finance" }
]);

// READ
db.students.find();                        // All records
db.students.find({ age: { $gt: 20 } });    // Logical operator
db.students.find({ name: { $regex: "^H" } }); // Pattern matching

// UPDATE
db.students.updateOne(
  { _id: 1 },
  { $set: { age: 21, dept: "Computer Engineering" } }
);

// DELETE
db.students.deleteOne({ _id: 3 });
