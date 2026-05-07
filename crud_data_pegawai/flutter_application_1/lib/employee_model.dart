class EmployeeModel {
  String id;
  String employeeName;
  String employeeSalary;
  String employeeAge;
  String profileImage;

  // BUAT CONSTRUCTOR AGAR KETIKA CLASS INI DILOAD, MAKA DATA
  // YANG DIMINTA HARUS DIPASSING SESUAI TIPE DATA YANG DITETAPKAN
  EmployeeModel({
    required this.id,
    required this.employeeName,
    required this.employeeSalary,
    required this.employeeAge,
    required this.profileImage,
  });

  // FUNGSI INI UNTUK MENGUBAH FORMAT DATA DARI JSON KE 
  // FORMAT YANG SESUAI DENGAN EMPLOYEE MODEL
  factory EmployeeModel.fromJson(Map<String, dynamic> json) => EmployeeModel(
        id: json['id'],
        employeeName: json['employee_name'],
        employeeSalary: json['employee_salary'],
        employeeAge: json['employee_age'],
        profileImage: json['profile_image'],
      );
}