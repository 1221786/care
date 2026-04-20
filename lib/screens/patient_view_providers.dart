import 'package:flutter/material.dart';
import '../models/provider.dart';
import '../models/user.dart';
import '../services/provider_service.dart';
import 'request_service_screen.dart';

class PatientViewProviders extends StatefulWidget {
  final User user;

  const PatientViewProviders({Key? key, required this.user}) : super(key: key);

  @override
  State<PatientViewProviders> createState() => _PatientViewProvidersState();
}

class _PatientViewProvidersState extends State<PatientViewProviders> {
  List<Provider> providers = [];
  List<Provider> filteredProviders = [];
  bool isLoading = true;
  String selectedSpecialization = '';
  String searchQuery = '';

  final List<String> specializations = [
    'All',
    'Cardiology',
    'Home Care Nursing',
    'Physiotherapy',
    'General Medicine',
    'Pediatrics',
    'Orthopedics',
  ];

  @override
  void initState() {
    super.initState();
    _loadProviders();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Find Providers'),
        elevation: 0,
      ),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                  _filterProviders();
                });
              },
              decoration: InputDecoration(
                hintText: 'Search providers...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: Colors.grey[300]!),
                ),
                filled: true,
                fillColor: Colors.grey[50],
              ),
            ),
          ),

          // Filter section
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: specializations.map((spec) {
                  final isSelected = selectedSpecialization == spec ||
                      (selectedSpecialization.isEmpty && spec == 'All');
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(spec),
                      selected: isSelected,
                      onSelected: (value) {
                        setState(() {
                          selectedSpecialization = spec == 'All' ? '' : spec;
                          _filterProviders();
                        });
                      },
                      selectedColor: const Color(0xFF667eea),
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : Colors.grey[700],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

          // Providers list
          Expanded(
            child: isLoading
                ? const Center(
                    child: CircularProgressIndicator(
                      valueColor:
                          AlwaysStoppedAnimation(Color(0xFF667eea)),
                    ),
                  )
                : filteredProviders.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(
                              Icons.search_off,
                              size: 60,
                              color: Colors.grey,
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'No providers found',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.all(16),
                        itemCount: filteredProviders.length,
                        itemBuilder: (context, index) {
                          return _buildProviderCard(filteredProviders[index]);
                        },
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildProviderCard(Provider provider) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: const Color(0xFF667eea),
                  child: const Icon(Icons.person, color: Colors.white),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        provider.fullName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF667eea).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          provider.specialization,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF667eea),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(Icons.star, color: Color(0xFFffc107), size: 16),
                    const SizedBox(width: 4),
                    Text(
                      provider.rating.toStringAsFixed(1),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                Row(
                  children: [
                    const Icon(Icons.phone, color: Color(0xFF667eea), size: 16),
                    const SizedBox(width: 4),
                    Text(provider.phone),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 40,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF667eea),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => RequestServiceScreen(
                        user: widget.user,
                        provider: provider,
                      ),
                    ),
                  );
                },
                child: const Text(
                  'Request Service',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _loadProviders() async {
    try {
      final data = await ProviderService.getProviders();
      setState(() {
        providers = data;
        filteredProviders = data;
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
      print('Error loading providers: $e');
    }
  }

  void _filterProviders() {
    filteredProviders = providers.where((provider) {
      bool matchesSearch = provider.fullName
              .toLowerCase()
              .contains(searchQuery.toLowerCase()) ||
          provider.specialization
              .toLowerCase()
              .contains(searchQuery.toLowerCase());

      bool matchesSpec = selectedSpecialization.isEmpty ||
          provider.specialization == selectedSpecialization;

      return matchesSearch && matchesSpec;
    }).toList();

    setState(() {});
  }
}
