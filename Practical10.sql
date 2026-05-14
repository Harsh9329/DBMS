// Aggregation Example: Average age per department
db.students.aggregate([
  { $group: { _id: "$dept", avgAge: { $avg: "$age" }, count: { $sum: 1 } } }
]);

// Aggregation with HAVING-like filter
db.students.aggregate([
  { $group: { _id: "$dept", totalAge: { $sum: "$age" } } },
  { $match: { totalAge: { $gt: 40 } } }
]);

// Create Indexes
db.students.createIndex({ name: 1 });          // Ascending index on name
db.students.createIndex({ age: -1 });          // Descending index on age
db.students.createIndex({ dept: 1, age: 1 });  // Compound index

// Query using index
db.students.find({ dept: "HR" }).sort({ age: -1 });
