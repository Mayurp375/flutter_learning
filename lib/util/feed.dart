import 'package:untitled/domain/data_model.dart';

class Feed {
  static final List<MyDataItem> mydataList = [
    MyDataItem(
      title: "Building Reusable UI Components",
      description:
          "Create modular and reusable SwiftUI views to keep your code clean and scalable.",
    ),
    MyDataItem(
      title: "State Management in SwiftUI",
      description:
          "Learn how @State, @Binding, and @ObservedObject help manage view data.",
    ),
    MyDataItem(
      title: "Async Networking",
      description: "Use async/await to fetch and decode JSON data from APIs.",
    ),
    MyDataItem(
      title: "SwiftUI Layout System",
      description: "Understand stacks, grids, and custom layout protocols.",
    ),
    MyDataItem(
      title: "Custom ViewModifiers",
      description: "Encapsulate styling logic into reusable modifiers.",
    ),
    MyDataItem(
      title: "Dark Mode Support",
      description:
          "Adapt your UI to look great in both light and dark environments.",
    ),
    MyDataItem(
      title: "Animations & Transitions",
      description:
          "Add smooth animations using withAnimation and transition modifiers.",
    ),
    MyDataItem(
      title: "App Storage & UserDefaults",
      description: "Persist lightweight user preferences across sessions.",
    ),
    MyDataItem(
      title: "Accessibility in SwiftUI",
      description: "Improve usability with labels, hints, and dynamic type.",
    ),
    MyDataItem(
      title: "Testing SwiftUI Views",
      description: "Write snapshot and unit tests to ensure UI stability.",
    ),
  ];

  final List<PatientData> tempPatients = [
    PatientData(
      id: "P001",
      name: "John Doe",
      age: 45,
      gender: "Male",
      diagnosis: "Hypertension",
      address: "123 Main Street",
      phone: "555-1234",
      photo: "https://picsum.photos/seed/<patient.id>/150",
    ),
    PatientData(
      id: "P002",
      name: "Emma Watson",
      age: 32,
      gender: "Female",
      diagnosis: "Diabetes Type 2",
      address: "45 Green Avenue",
      phone: "555-5678",
      photo: "https://picsum.photos/seed/<patient.id>/150",
    ),
    PatientData(
      id: "P003",
      name: "Michael Brown",
      age: 29,
      gender: "Male",
      diagnosis: "Asthma",
      address: "78 Park Lane",
      phone: "555-1122",
      photo: "https://picsum.photos/seed/<patient.id>/150",
    ),
    PatientData(
      id: "P004",
      name: "Sophia Johnson",
      age: 54,
      gender: "Female",
      diagnosis: "Arthritis",
      address: "89 Sunset Blvd",
      phone: "555-3344",
      photo: "https://picsum.photos/seed/<patient.id>/150",
    ),
    PatientData(
      id: "P005",
      name: "Liam Wilson",
      age: 40,
      gender: "Male",
      diagnosis: "High Cholesterol",
      address: "12 Lake View Road",
      phone: "555-7788",
      photo: "https://picsum.photos/seed/<patient.id>/150",
    ),
    PatientData(
      id: "P006",
      name: "Olivia Garcia",
      age: 26,
      gender: "Female",
      diagnosis: "Migraines",
      address: "88 River Street",
      phone: "555-9900",
      photo: "https://picsum.photos/seed/<patient.id>/150",
    ),
    PatientData(
      id: "P007",
      name: "Noah Miller",
      age: 36,
      gender: "Male",
      diagnosis: "Back Pain",
      address: "45 Hilltop Drive",
      phone: "555-2100",
      photo: "https://picsum.photos/seed/<patient.id>/150",
    ),
    PatientData(
      id: "P008",
      name: "Ava Martinez",
      age: 22,
      gender: "Female",
      diagnosis: "Anxiety",
      address: "67 Ocean Road",
      phone: "555-9821",
      photo: "https://picsum.photos/seed/<patient.id>/150",
    ),
    PatientData(
      id: "P009",
      name: "James Anderson",
      age: 60,
      gender: "Male",
      diagnosis: "Heart Disease",
      address: "34 Cherry Lane",
      phone: "555-6655",
      photo: "https://picsum.photos/seed/<patient.id>/150",
    ),
    PatientData(
      id: "P010",
      name: "Mia Thompson",
      age: 48,
      gender: "Female",
      diagnosis: "Thyroid Disorder",
      address: "21 Maple Street",
      phone: "555-9933",
      photo: "https://picsum.photos/seed/<patient.id>/150",
    ),
  ];




// static List list = [
  //   MyCustomCard(cardTitle: 'Card 1'),
  //   MyCustomCard(cardTitle: 'Card 2'),
  //   MyCustomCard(cardTitle: 'Card 3'),
  //   MyCustomCard(cardTitle: 'Card 3'),
  //   MyCustomCard(cardTitle: 'Card 3'),
  //   MyCustomCard(cardTitle: 'Card 3'),
  //   MyCustomCard(cardTitle: 'Card 3'),
  //   MyCustomCard(cardTitle: 'Card 3'),
  //   MyCustomCard(cardTitle: 'Card 3'),
  //   MyCustomCard(cardTitle: 'Card 3'),
  //   MyCustomCard(cardTitle: 'Card 3'),
  //   MyCustomCard(cardTitle: 'Card 3'),
  //   MyCustomCard(cardTitle: 'Card 3'),
  // ];
}



