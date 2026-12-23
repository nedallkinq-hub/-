import 'package:flutter/material.dart';
import '../models/app_config_model.dart';
import '../models/order_model.dart';
import '../services/config_service.dart';
import '../services/order_service.dart';

class OrderScreen extends StatefulWidget {
  const OrderScreen({super.key});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _metersController = TextEditingController();
  final _notesController = TextEditingController();

  final _orderService = OrderService();
  final _configService = ConfigService();

  String? _selectedFabric;
  String? _selectedCurrencyCode;
  final List<OrderItem> _items = [];
  bool _submitting = false;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _metersController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _addItem() {
    final fabric = _selectedFabric;
    final meters = double.tryParse(_metersController.text.trim()) ?? 0;
    if (fabric == null || fabric.isEmpty || meters <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('اختر نوع القماش وأدخل متراجاً صحيحاً.')),
      );
      return;
    }

    setState(() {
      _items.add(
        OrderItem(
          fabricName: fabric,
          meters: meters,
          notes: _notesController.text.trim().isEmpty
              ? null
              : _notesController.text.trim(),
        ),
      );
      _metersController.clear();
      _notesController.clear();
    });
  }

  Future<void> _submitOrder({
    required bool ordersEnabled,
    required String currencyCode,
  }) async {
    if (!ordersEnabled) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('استقبال الطلبات مغلق حالياً من الإدارة.')),
      );
      return;
    }

    final name = _nameController.text.trim();
    final phone = _phoneController.text.trim();
    if (name.isEmpty || phone.isEmpty || _items.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('يرجى إدخال الاسم ورقم الهاتف وإضافة صنف واحد على الأقل.'),
        ),
      );
      return;
    }

    setState(() => _submitting = true);
    try {
      final itemsWithCurrency = _items
          .map(
            (i) => OrderItem(
              fabricName: i.fabricName,
              meters: i.meters,
              notes: i.notes == null || i.notes!.isEmpty
                  ? 'العملة: $currencyCode'
                  : '${i.notes} | العملة: $currencyCode',
            ),
          )
          .toList();

      final order = TextileOrder(
        customerName: name,
        customerPhone: phone,
        createdAt: DateTime.now().millisecondsSinceEpoch,
        items: itemsWithCurrency,
      );

      final orderId = await _orderService.createOrder(order);
      if (!mounted) return;

      setState(() {
        _items.clear();
        _nameController.clear();
        _phoneController.clear();
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('تم إرسال الطلب بنجاح (#$orderId)')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('تعذر إرسال الطلب: $e')),
      );
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(TextileOrder.companyName),
        ),
        body: StreamBuilder<bool>(
          stream: _configService.watchOrdersEnabled(),
          builder: (context, ordersSnap) {
            final ordersEnabled = ordersSnap.data ?? true;

            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                StreamBuilder<AnnouncementConfig>(
                  stream: _configService.watchAnnouncement(),
                  builder: (context, annSnap) {
                    final ann = annSnap.data;
                    if (ann == null || !ann.enabled || ann.body.isEmpty) {
                      return const SizedBox.shrink();
                    }
                    return Card(
                      color: Colors.amber.shade100,
                      margin: const EdgeInsets.only(bottom: 14),
                      child: ListTile(
                        leading: const Icon(Icons.campaign),
                        title: Text(
                          ann.title.isEmpty ? 'تنبيه من الإدارة' : ann.title,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(ann.body),
                      ),
                    );
                  },
                ),
                if (!ordersEnabled)
                  Card(
                    color: Colors.red.shade100,
                    margin: const EdgeInsets.only(bottom: 14),
                    child: const ListTile(
                      leading: Icon(Icons.lock, color: Colors.red),
                      title: Text('استقبال الطلبات متوقف حالياً'),
                      subtitle: Text(
                        'للاستفسار يرجى التواصل على الرقم المعتمد: ${TextileOrder.approvedPhone}',
                      ),
                    ),
                  ),
                TextField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'اسم الزبون / المحل',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'رقم الهاتف',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),
                StreamBuilder<List<CurrencyConfig>>(
                  stream: _configService.watchCurrencies(),
                  builder: (context, currSnap) {
                    final activeCurrencies = (currSnap.data ?? [])
                        .where((c) => c.active)
                        .toList();
                    final codes = activeCurrencies.isEmpty
                        ? ['USD', 'SYP']
                        : activeCurrencies.map((c) => c.code).toList();
                    final currentCode =
                        codes.contains(_selectedCurrencyCode)
                            ? _selectedCurrencyCode!
                            : codes.first;

                    return DropdownButtonFormField<String>(
                      value: currentCode,
                      decoration: const InputDecoration(
                        labelText: 'العملة المعتمدة للطلب',
                        border: OutlineInputBorder(),
                      ),
                      items: activeCurrencies.isEmpty
                          ? codes
                              .map((code) => DropdownMenuItem(
                                    value: code,
                                    child: Text(code),
                                  ))
                              .toList()
                          : activeCurrencies
                              .map((c) => DropdownMenuItem(
                                    value: c.code,
                                    child: Text('${c.name} (${c.code})'),
                                  ))
                              .toList(),
                      onChanged: (v) =>
                          setState(() => _selectedCurrencyCode = v),
                    );
                  },
                ),
                const SizedBox(height: 12),
                StreamBuilder<List<FabricConfig>>(
                  stream: _configService.watchFabrics(),
                  builder: (context, fabSnap) {
                    final activeFabrics = (fabSnap.data ?? [])
                        .where((f) => f.active)
                        .toList();
                    final names = activeFabrics.isEmpty
                        ? TextileOrder.fabricTypes
                        : activeFabrics.map((f) => f.name).toList();
                    final selected =
                        names.contains(_selectedFabric) ? _selectedFabric : names.first;

                    return DropdownButtonFormField<String>(
                      value: selected,
                      decoration: const InputDecoration(
                        labelText: 'نوع القماش',
                        border: OutlineInputBorder(),
                      ),
                      items: names
                          .map(
                            (name) => DropdownMenuItem(
                              value: name,
                              child: Text(name),
                            ),
                          )
                          .toList(),
                      onChanged: (v) => setState(() => _selectedFabric = v),
                    );
                  },
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _metersController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        decoration: const InputDecoration(
                          labelText: 'الكمية (أمتار)',
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton.icon(
                      onPressed: ordersEnabled ? _addItem : null,
                      icon: const Icon(Icons.add),
                      label: const Text('إضافة'),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _notesController,
                  decoration: const InputDecoration(
                    labelText: 'ملاحظات (اختياري)',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 14),
                ..._items.asMap().entries.map((entry) {
                  final i = entry.key;
                  final item = entry.value;
                  return Card(
                    child: ListTile(
                      title: Text('${item.fabricName} — ${item.meters} م'),
                      subtitle: item.notes == null ? null : Text(item.notes!),
                      trailing: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => setState(() => _items.removeAt(i)),
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 16),
                StreamBuilder<List<CurrencyConfig>>(
                  stream: _configService.watchCurrencies(),
                  builder: (context, currSnap) {
                    final activeCurrencies = (currSnap.data ?? [])
                        .where((c) => c.active)
                        .toList();
                    final codes = activeCurrencies.isEmpty
                        ? ['USD', 'SYP']
                        : activeCurrencies.map((c) => c.code).toList();
                    final currentCode =
                        codes.contains(_selectedCurrencyCode)
                            ? _selectedCurrencyCode!
                            : codes.first;

                    return SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        onPressed: (!ordersEnabled || _submitting)
                            ? null
                            : () => _submitOrder(
                                  ordersEnabled: ordersEnabled,
                                  currencyCode: currentCode,
                                ),
                        child: _submitting
                            ? const CircularProgressIndicator()
                            : const Text('إرسال الطلب'),
                      ),
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
