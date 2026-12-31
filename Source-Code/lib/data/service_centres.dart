class ServiceCentre {
  const ServiceCentre({
    required this.id,
    required this.name,
    required this.type,
    required this.address,
    required this.city,
    required this.state,
    required this.distanceKm,
    required this.hours,
    required this.helpline,
    required this.services,
  });

  final String id;
  final String name;
  final String type; // e-Sevai / CSC, Revenue / Tahsildar, Bank / DBT
  final String address;
  final String city;
  final String state;
  final double distanceKm;
  final String hours;
  final String helpline;
  final List<String> services;
}

class ServiceCentreDirectory {
  ServiceCentreDirectory._();

  static const List<ServiceCentre> _centres = [
    ServiceCentre(
      id: 'csc-1',
      name: 'e-Sevai & Common Service Centre',
      type: 'e-Sevai / CSC',
      address: '142 Avinashi Road, Peelamedu',
      city: 'Coimbatore',
      state: 'Tamil Nadu',
      distanceKm: 1.4,
      hours: '9:30 AM – 6:00 PM',
      helpline: '1800-425-1333',
      services: ['Income Certificate', 'First-Graduate Cert', 'e-KYC'],
    ),
    ServiceCentre(
      id: 'rev-1',
      name: 'Taluk / Tahsildar Revenue Office',
      type: 'Revenue / Tahsildar',
      address: 'Collectorate Complex, State Bank Road',
      city: 'Coimbatore',
      state: 'Tamil Nadu',
      distanceKm: 3.1,
      hours: '10:00 AM – 5:30 PM',
      helpline: '0422-2301114',
      services: ['Income Certificate', 'Community Certificate', 'Nativity'],
    ),
    ServiceCentre(
      id: 'bank-1',
      name: 'Nationalized Bank DBT & Aadhaar Seva',
      type: 'Bank / DBT',
      address: '48 Cross Cut Road, Gandhipuram',
      city: 'Coimbatore',
      state: 'Tamil Nadu',
      distanceKm: 2.3,
      hours: '10:00 AM – 4:00 PM',
      helpline: '1800-11-2211',
      services: ['Bank DBT Linking', 'Aadhaar Seeding', 'Passbook Update'],
    ),
    ServiceCentre(
      id: 'csc-2',
      name: 'District Citizen e-Governance Hub',
      type: 'e-Sevai / CSC',
      address: '18 Anna Salai, Near Central Bus Stand',
      city: 'Chennai',
      state: 'Tamil Nadu',
      distanceKm: 4.6,
      hours: '9:00 AM – 6:30 PM',
      helpline: '1800-425-6000',
      services: ['OTR Registration', 'e-KYC', 'Grievance Redressal'],
    ),
  ];

  static List<ServiceCentre> findNearby({
    required String city,
    required String state,
    String? typeFilter,
  }) {
    final normalizedCity = city.trim().toLowerCase();
    final items = _centres.where((c) {
      if (typeFilter != null && typeFilter != 'All' && c.type != typeFilter) {
        return false;
      }
      return true;
    }).toList();

    items.sort((a, b) {
      final aCity = a.city.toLowerCase() == normalizedCity ? 0 : 1;
      final bCity = b.city.toLowerCase() == normalizedCity ? 0 : 1;
      if (aCity != bCity) return aCity.compareTo(bCity);
      return a.distanceKm.compareTo(b.distanceKm);
    });

    return items;
  }
}
