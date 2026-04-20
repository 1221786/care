import 'package:flutter/material.dart';
import '../models/user.dart';
import '../models/provider.dart';
import '../services/provider_service.dart';

class NurseProfile extends StatefulWidget {
  final User user;

  const NurseProfile({Key? key, required this.user}) : super(key: key);

  @override
  State<NurseProfile> createState() => _NurseProfileState();
}

class _NurseProfileState extends State<NurseProfile> {
  final bioController = TextEditingController();
  final specializationController = TextEditingController();
  final experienceController = TextEditingController();
  final hourlyRateController = TextEditingController();
  final phoneController = TextEditingController();

  bool isAvailable = true;
  bool isLoading = false;
  Provider? provider;

  final List<String> specializations = [
    'Home Nursing Care',
    'Physiotherapy',
    'Medication Administration',
    'Post-Surgery Care',
    'Pediatric Care',
    'Elderly Care',
    'Wound Care',
    'IV Therapy',
    'Blood Pressure Monitoring',
    'Diabetes Management',
  ];

  final List<String> certifications = [
    'Registered Nurse (RN)',
    'Licensed Practical Nurse (LPN)',
    'Certified Nursing Assistant (CNA)',
    'Advanced Cardiac Life Support (ACLS)',
    'Basic Life Support (BLS)',
    'Pediatric Advanced Life Support (PALS)',
    'Wound Care Certification',
    'IV Therapy Certification',
    'Diabetes Management Certification',
  ];

  List<String> selectedCertifications = [];

  @override
  void initState() {
    super.initState();
    _loadProviderProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Professional Profile'),
        backgroundColor: const Color(0xFF667eea),
        elevation: 0,
        actions: [
          TextButton(
            onPressed: isLoading ? null : _saveProfile,
            child: const Text(
              'Save',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation(Color(0xFF667eea)),
              ),
            )
          : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Profile Header
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 40,
                            backgroundColor: Colors.white,
                            child: Text(
                              widget.user.fullName[0].toUpperCase(),
                              style: const TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF667eea),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  widget.user.fullName,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  widget.user.email,
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 14,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: isAvailable ? Colors.green : Colors.red,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    isAvailable ? 'Available' : 'Unavailable',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Basic Information
                    const Text(
                      'Basic Information',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    _buildTextField(
                      controller: phoneController,
                      label: 'Phone Number',
                      icon: Icons.phone,
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 16),
                    _buildTextField(
                      controller: specializationController,
                      label: 'Specialization',
                      icon: Icons.medical_services,
                    ),
                    const SizedBox(height: 16),
                    _buildTextField(
                      controller: experienceController,
                      label: 'Years of Experience',
                      icon: Icons.work,
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 16),
                    _buildTextField(
                      controller: hourlyRateController,
                      label: 'Hourly Rate (\$)',
                      icon: Icons.attach_money,
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 20),

                    // Professional Bio
                    const Text(
                      'Professional Bio',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: bioController,
                      maxLines: 4,
                      decoration: InputDecoration(
                        hintText: 'Tell patients about your experience and approach to care...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        contentPadding: const EdgeInsets.all(16),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Availability Toggle
                    const Text(
                      'Availability',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey[200]!),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Accept New Requests',
                            style: TextStyle(fontSize: 16),
                          ),
                          Switch(
                            value: isAvailable,
                            onChanged: (value) {
                              setState(() => isAvailable = value);
                            },
                            activeColor: const Color(0xFF667eea),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Certifications
                    const Text(
                      'Certifications',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: certifications.map((cert) {
                        final isSelected = selectedCertifications.contains(cert);
                        return FilterChip(
                          label: Text(cert),
                          selected: isSelected,
                          onSelected: (selected) {
                            setState(() {
                              if (selected) {
                                selectedCertifications.add(cert);
                              } else {
                                selectedCertifications.remove(cert);
                              }
                            });
                          },
                          selectedColor: const Color(0xFF667eea).withOpacity(0.2),
                          checkmarkColor: const Color(0xFF667eea),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 20),

                    // Upload Certification Button
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF28a745),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        onPressed: _uploadCertification,
                        icon: const Icon(Icons.upload_file, color: Colors.white),
                        label: const Text(
                          'Upload Certification Document',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Settings Section
                    const Text(
                      'Settings',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),
                    _buildSettingsCard(
                      'Notification Preferences',
                      'Manage when you receive notifications',
                      Icons.notifications,
                      () => _showNotificationSettings(),
                    ),
                    const SizedBox(height: 10),
                    _buildSettingsCard(
                      'Payment Methods',
                      'Manage your payment options',
                      Icons.payment,
                      () => _showPaymentMethods(),
                    ),
                    const SizedBox(height: 10),
                    _buildSettingsCard(
                      'Schedule Management',
                      'Set your availability schedule',
                      Icons.schedule,
                      () => _showScheduleManagement(),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: const Color(0xFF667eea)),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        contentPadding: const EdgeInsets.all(16),
      ),
    );
  }

  Widget _buildSettingsCard(String title, String subtitle, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey[200]!),
        ),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFF667eea)),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Future<void> _loadProviderProfile() async {
    setState(() => isLoading = true);
    try {
      // For now, we'll initialize with default values
      // In a real app, this would load from the API
      bioController.text = 'Experienced registered nurse with 5+ years in home healthcare. Specialized in elderly care and chronic disease management.';
      specializationController.text = 'Home Nursing Care';
      experienceController.text = '5';
      hourlyRateController.text = '50';
      phoneController.text = widget.user.phone;
      selectedCertifications = ['Registered Nurse (RN)', 'Basic Life Support (BLS)'];
    } catch (e) {
      print('Error loading profile: $e');
    } finally {
      setState(() => isLoading = false);
    }
  }

  Future<void> _saveProfile() async {
    setState(() => isLoading = true);
    try {
      // TODO: Implement API call to save profile
      await Future.delayed(const Duration(seconds: 1)); // Simulate API call
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile updated successfully')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to update profile')),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  void _uploadCertification() {
    // TODO: Implement file upload functionality
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Certification upload feature coming soon')),
    );
  }

  void _showNotificationSettings() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Notification Preferences',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            _buildNotificationToggle('New Service Requests', true),
            _buildNotificationToggle('Schedule Reminders', true),
            _buildNotificationToggle('Payment Notifications', true),
            _buildNotificationToggle('Messages from Patients', false),
          ],
        ),
      ),
    );
  }

  Widget _buildNotificationToggle(String title, bool initialValue) {
    return StatefulBuilder(
      builder: (context, setState) => SwitchListTile(
        title: Text(title),
        value: initialValue,
        onChanged: (value) {
          setState(() => initialValue = value);
        },
        activeColor: const Color(0xFF667eea),
      ),
    );
  }

  void _showPaymentMethods() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Payment Methods',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            _buildPaymentMethod('Bank Transfer', '****1234', true),
            _buildPaymentMethod('PayPal', 'nurse@example.com', false),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF667eea),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  // TODO: Add new payment method
                },
                child: const Text(
                  'Add Payment Method',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentMethod(String type, String details, bool isDefault) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                type,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                details,
                style: TextStyle(color: Colors.grey[600], fontSize: 12),
              ),
            ],
          ),
          if (isDefault)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFF28a745),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                'Default',
                style: TextStyle(color: Colors.white, fontSize: 10),
              ),
            ),
        ],
      ),
    );
  }

  void _showScheduleManagement() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isScrollControlled: true,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.8,
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Availability Schedule',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView(
                children: [
                  _buildDaySchedule('Monday', true, '9:00 AM - 5:00 PM'),
                  _buildDaySchedule('Tuesday', true, '9:00 AM - 5:00 PM'),
                  _buildDaySchedule('Wednesday', true, '9:00 AM - 5:00 PM'),
                  _buildDaySchedule('Thursday', true, '9:00 AM - 5:00 PM'),
                  _buildDaySchedule('Friday', true, '9:00 AM - 5:00 PM'),
                  _buildDaySchedule('Saturday', false, 'Not Available'),
                  _buildDaySchedule('Sunday', false, 'Not Available'),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF667eea),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  // TODO: Save schedule
                  Navigator.pop(context);
                },
                child: const Text(
                  'Save Schedule',
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDaySchedule(String day, bool available, String hours) {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            day,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          Row(
            children: [
              Text(
                hours,
                style: TextStyle(
                  color: available ? Colors.black : Colors.grey[600],
                  fontSize: 12,
                ),
              ),
              const SizedBox(width: 12),
              Switch(
                value: available,
                onChanged: (value) {
                  // TODO: Update availability
                },
                activeColor: const Color(0xFF667eea),
              ),
            ],
          ),
        ],
      ),
    );
  }
}