import 'package:flutter/material.dart';
import 'package:integrasi_api_mobile/models/payment_model.dart';
import 'package:integrasi_api_mobile/services/payment_service.dart';
import 'package:integrasi_api_mobile/services/auth_service.dart';
import 'package:integrasi_api_mobile/widgets/loading_indicator.dart';
import 'package:intl/intl.dart';

class PaymentListScreen extends StatefulWidget {
  const PaymentListScreen({super.key});

  @override
  State<PaymentListScreen> createState() => _PaymentListScreenState();
}

class _PaymentListScreenState extends State<PaymentListScreen> {
  List<PaymentModel> _payments = [];
  bool _isLoading = true;
  String _errorMessage = '';
  String _role = 'user';

  @override
  void initState() {
    super.initState();
    _loadRole();
    _fetchPayments();
  }

  Future<void> _loadRole() async {
    final role = await AuthService.getRole();
    if (mounted) {
      setState(() {
        _role = role ?? 'user';
      });
    }
  }

  Future<void> _fetchPayments() async {
    setState(() {
      _isLoading = true;
      _errorMessage = '';
    });

    try {
      final payments = await PaymentService.getPayments();
      if (mounted) {
        setState(() {
          _payments = payments;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _errorMessage = e.toString().replaceAll('Exception: ', '');
        });
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _verifyPayment(String id) async {
    try {
      await PaymentService.verifyPayment(id);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Pembayaran berhasil diverifikasi')),
        );
        _fetchPayments();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString().replaceAll('Exception: ', ''))),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Pembayaran'),
        backgroundColor: const Color(0xFF1A1A2E),
        foregroundColor: Colors.white,
      ),
      body: _isLoading
          ? const LoadingIndicator(message: 'Memuat data pembayaran...')
          : _errorMessage.isNotEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(_errorMessage, style: const TextStyle(color: Colors.red)),
                      ElevatedButton(
                        onPressed: _fetchPayments,
                        child: const Text('Coba Lagi'),
                      ),
                    ],
                  ),
                )
              : _payments.isEmpty
                  ? const Center(child: Text('Belum ada data pembayaran'))
                  : RefreshIndicator(
                      onRefresh: _fetchPayments,
                      child: ListView.builder(
                        padding: const EdgeInsets.all(12),
                        itemCount: _payments.length,
                        itemBuilder: (context, index) {
                          final payment = _payments[index];
                          return _buildPaymentCard(payment);
                        },
                      ),
                    ),
    );
  }

  Widget _buildPaymentCard(PaymentModel payment) {
    Color statusColor;
    switch (payment.status) {
      case 'success':
        statusColor = Colors.green;
        break;
      case 'failed':
        statusColor = Colors.red;
        break;
      default:
        statusColor = Colors.orange;
    }

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Column(
        children: [
          ListTile(
            title: Text(
              payment.paymentCode ?? 'No Code',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('User: ${payment.userDetail?.name ?? 'Unknown'}'),
                Text('Metode: ${payment.method}'),
                Text('Bank: ${payment.bankName ?? '-'}'),
              ],
            ),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: statusColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                payment.status?.toUpperCase() ?? 'PENDING',
                style: TextStyle(
                  color: statusColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 10,
                ),
              ),
            ),
          ),
          if (payment.proofOfPayment != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: InkWell(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) => Dialog(
                      child: Image.network(payment.proofOfPayment!),
                    ),
                  );
                },
                child: Text(
                  'Lihat Bukti Bayar',
                  style: TextStyle(
                    color: Colors.blue.shade700,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Jumlah: Rp ${payment.amount}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                if (_role == 'admin' && payment.status == 'pending')
                  ElevatedButton(
                    onPressed: () => _verifyPayment(payment.id!),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Verifikasi'),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
