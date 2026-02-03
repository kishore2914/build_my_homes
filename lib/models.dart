// lib/models.dart

class Project {
  final String id;
  final String title;
  final String description;
  final String type;
  final DateTime startDate;
  final DateTime endDate;
  final int teamSize;
  final int phases;
  final double budget;
  final double spent;
  final String status;

  Project({
    required this.id,
    required this.title,
    required this.description,
    required this.type,
    required this.startDate,
    required this.endDate,
    required this.teamSize,
    required this.phases,
    required this.budget,
    required this.spent,
    required this.status,
  });

  double get progress => (spent / budget).clamp(0.0, 1.0);
}

class Phase {
  final String id;
  final String title;
  final String projectTitle;
  final String contractor;
  final double budget;
  final double spent;
  final double progress;
  final String status;
  final DateTime startDate;
  final DateTime endDate;

  Phase({
    required this.id,
    required this.title,
    required this.projectTitle,
    required this.contractor,
    required this.budget,
    required this.spent,
    required this.progress,
    required this.status,
    required this.startDate,
    required this.endDate,
  });
}

class Transaction {
  final String id;
  final String category;
  final double amount;
  final DateTime date;
  final bool isIncome;
  final String description;
  final String projectTitle;
  final String phaseTitle;
  final String vendor;
  final String payMethod;
  final double gstAmount;

  Transaction({
    required this.id,
    required this.category,
    required this.amount,
    required this.date,
    required this.isIncome,
    required this.description,
    required this.projectTitle,
    required this.phaseTitle,
    required this.vendor,
    required this.payMethod,
    required this.gstAmount,
  });
}

class MaterialItem {
  final String id;
  final String name;
  final String category;
  final double rate;
  final String unit;
  final double quantity;
  final String supplier;
  final String status;
  final String projectName;
  final String description;
  final String specifications;
  final String hsnCode;
  final DateTime lastUpdated;
  final String createdBy;

  MaterialItem({
    required this.id,
    required this.name,
    required this.category,
    required this.rate,
    required this.unit,
    required this.quantity,
    required this.supplier,
    required this.status,
    required this.projectName,
    required this.description,
    required this.specifications,
    required this.hsnCode,
    required this.lastUpdated,
    required this.createdBy,
  });
}

class MockData {
  static List<Project> projects = [
    Project(
      id: '1',
      title: 'KG Mall',
      description: 'A large building with numerous retail stores, restaurants, and services.',
      type: 'Commercial',
      startDate: DateTime(2025, 9, 16),
      endDate: DateTime(2025, 9, 30),
      teamSize: 5,
      phases: 3,
      budget: 300000,
      spent: 1715,
      status: 'Pending',
    ),
    Project(
      id: '2',
      title: 'Cineplex',
      description: 'A movie theater complex that contains multiple separate screens.',
      type: 'Residential',
      startDate: DateTime(2025, 9, 10),
      endDate: DateTime(2025, 9, 30),
      teamSize: 8,
      phases: 4,
      budget: 250000,
      spent: 6002,
      status: 'Completed',
    ),
  ];

  static List<Phase> phases = [
    Phase(
      id: '1',
      title: 'Test',
      projectTitle: 'Cineplex',
      contractor: 'Mathew',
      budget: 5000,
      spent: 4226,
      progress: 1.0,
      status: 'Completed',
      startDate: DateTime(2025, 9, 10),
      endDate: DateTime(2025, 9, 17),
    ),
    Phase(
      id: '2',
      title: 'Test 3',
      projectTitle: 'Cineplex',
      contractor: 'Chennammal',
      budget: 500,
      spent: 500,
      progress: 1.0,
      status: 'Completed',
      startDate: DateTime(2025, 9, 11),
      endDate: DateTime(2025, 9, 13),
    ),
    Phase(
      id: '3',
      title: 'Test 4',
      projectTitle: 'Cineplex',
      contractor: 'Mathew',
      budget: 2000,
      spent: 1701,
      progress: 1.0,
      status: 'Completed',
      startDate: DateTime(2025, 9, 15),
      endDate: DateTime(2025, 9, 20),
    ),
    Phase(
      id: '4',
      title: 'Test 2',
      projectTitle: 'Cineplex',
      contractor: 'Kishore',
      budget: 1500,
      spent: 150,
      progress: 0.45,
      status: 'In Progress',
      startDate: DateTime(2025, 9, 25),
      endDate: DateTime(2025, 10, 11),
    ),
    Phase(
      id: '5',
      title: 'Store',
      projectTitle: 'KG Mall',
      contractor: 'Lavanya',
      budget: 1000,
      spent: 500,
      progress: 0.5,
      status: 'In Progress',
      startDate: DateTime(2025, 10, 1),
      endDate: DateTime(2025, 10, 9),
    ),
    Phase(
      id: '6',
      title: 'Shopping',
      projectTitle: 'KG Mall',
      contractor: 'Hari',
      budget: 3000,
      spent: 0,
      progress: 0.0,
      status: 'Not Started',
      startDate: DateTime(2025, 10, 13),
      endDate: DateTime(2025, 11, 27),
    ),
    Phase(
      id: '7',
      title: 'Test Mail',
      projectTitle: 'KG Mall',
      contractor: 'Kishore S',
      budget: 1000,
      spent: 0,
      progress: 0.0,
      status: 'Not Started',
      startDate: DateTime(2025, 11, 25),
      endDate: DateTime(2025, 11, 30),
    ),
  ];

  static List<Transaction> transactions = [
    Transaction(
      id: '1',
      category: 'Milestone Payment',
      amount: 5000,
      date: DateTime(2026, 1, 7),
      isIncome: true,
      description: 'Milestone Payment',
      projectTitle: 'KG Mall',
      phaseTitle: 'Store',
      vendor: 'Lavanya',
      payMethod: 'Bank Transfer',
      gstAmount: 0,
    ),
    Transaction(
      id: '2',
      category: 'Labour',
      amount: 1500,
      date: DateTime(2026, 1, 6),
      isIncome: false,
      description: 'Weekly Labour Charges',
      projectTitle: 'Cineplex',
      phaseTitle: 'Test 4',
      vendor: 'Mathew',
      payMethod: 'Cash',
      gstAmount: 0,
    ),
    Transaction(
      id: '3',
      category: 'Material Purchase',
      amount: 4226,
      date: DateTime(2026, 1, 5),
      isIncome: false,
      description: 'Cement Purchase',
      projectTitle: 'Cineplex',
      phaseTitle: 'Test',
      vendor: 'UltraTech',
      payMethod: 'UPI',
      gstAmount: 760.68,
    ),
     Transaction(
      id: '4',
      category: 'Plumbing',
      amount: 2500,
      date: DateTime(2026, 1, 4),
      isIncome: false,
      description: 'Pipe installation',
      projectTitle: 'Cineplex',
      phaseTitle: 'Test 2',
      vendor: 'Arun',
      payMethod: 'Bank Transfer',
      gstAmount: 450,
    ),
    Transaction(
      id: '5',
      category: 'Transport',
      amount: 1600,
      date: DateTime(2026, 1, 3),
      isIncome: false,
      description: 'Gravel shipping',
      projectTitle: 'KG Mall',
      phaseTitle: 'Store',
      vendor: 'Kevin',
      payMethod: 'Cash',
      gstAmount: 0,
    ),
    Transaction(
      id: '6',
      category: 'Advance Payment',
      amount: 1000,
      date: DateTime(2026, 1, 2),
      isIncome: true,
      description: 'Advance',
      projectTitle: 'Cineplex',
      phaseTitle: 'Test',
      vendor: 'Suresh',
      payMethod: 'UPI',
      gstAmount: 0,
    ),
  ];

  static List<MaterialItem> materials = [
    MaterialItem(
      id: '1',
      name: 'Test 2',
      category: 'Cement & Concrete',
      rate: 100,
      unit: 'Kg',
      quantity: 10,
      supplier: 'Hari',
      status: 'In Stock',
      projectName: 'Unknown',
      description: 'Construction material for Dummy',
      specifications: 'Standard construction grade material',
      hsnCode: 'Not Specified',
      lastUpdated: DateTime(2025, 10, 7),
      createdBy: 'Admin: Fedrick',
    ),
    MaterialItem(
      id: '2',
      name: 'test',
      category: 'Cement & Concrete',
      rate: 1,
      unit: 'Kg',
      quantity: 1,
      supplier: 'Mathew',
      status: 'Ordered',
      projectName: 'Unknown',
      description: 'Construction material for Dummy',
      specifications: 'Standard construction grade material',
      hsnCode: 'Not Specified',
      lastUpdated: DateTime(2025, 10, 7),
      createdBy: 'Admin: Fedrick',
    ),
  ];
}
