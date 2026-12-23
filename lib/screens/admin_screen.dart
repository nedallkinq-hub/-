import 'package:flutter/material.dart';
import '../models/app_config_model.dart';
import '../models/order_model.dart';
import '../services/config_service.dart';
import '../services/order_service.dart';

class AdminScreen extends StatefulWidget {
  const AdminScreen({super.key});

  @override
  State<AdminScreen> createState() => _AdminScreenState();
}

class _AdminScreenState extends State<AdminScreen> {
  final _orderService = OrderService();
  final _configService = ConfigService();

  // تحكم الرسائل الجماعية
  final _annTitleCtrl = TextEditingController();
  final _annBodyCtrl = TextEditingController();
  bool _annEnabled = true;
  bool _annLoaded = false;

  // إضافة عملة
  final _currCodeCtrl = TextEditingController();
  final _currNameCtrl = TextEditingController();
  final _currSymbolCtrl = TextEditingController();
  final _currRateCtrl = TextEditingController(text: '1.0');

  // إضافة قماش
  final _fabricNameCtrl = TextEditingController();
  final _fabricPriceCtrl = TextEditingController(text: '0');

  @override
  void dispose() {
    _annTitleCtrl.dispose();
    _annBodyCtrl.dispose();
    _currCodeCtrl.dispose();
    _currNameCtrl.dispose();
    _currSymbolCtrl.dispose();
    _currRateCtrl.dispose();
    _fabricNameCtrl.dispose();
    _fabricPriceCtrl.dispose();
    super.dispose();
  }

  void _showMsg(String text) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  }

  Future<void> _saveCurrency() async {
    final code = _currCodeCtrl.text.trim().toUpperCase();
    final name = _currNameCtrl.text.trim();
    final symbol = _currSymbolCtrl.text.trim();
    final rate = double.tryParse(_currRateCtrl.text.trim()) ?? 1.0;

    if (code.isEmpty || name.isEmpty) {
      _showMsg('أدخل رمز العملة واسمها.');
      return;
    }

    await _configService.upsertCurrency(
      CurrencyConfig(
        code: code,
        name: name,
        symbol: symbol.isEmpty ? code : symbol,
        rateToBase: rate,
        active: true,
      ),
    );
    _currCodeCtrl.clear();
    _currNameCtrl.clear();
    _currSymbolCtrl.clear();
    _currRateCtrl.text = '1.0';
    _showMsg('تم حفظ العملة $code');
  }

  Future<void> _saveFabric() async {
    final name = _fabricNameCtrl.text.trim();
    final price = double.tryParse(_fabricPriceCtrl.text.trim()) ?? 0;
    if (name.isEmpty) {
      _showMsg('أدخل اسم القماش.');
      return;
    }

    await _configService.addOrUpdateFabric(
      FabricConfig(id: '', name: name, pricePerMeter: price, active: true),
    );
    _fabricNameCtrl.clear();
    _fabricPriceCtrl.text = '0';
    _showMsg('تم إضافة القماش: $name');
  }

  Future<void> _sendAnnouncement() async {
    final body = _annBodyCtrl.text.trim();
    if (body.isEmpty && _annEnabled) {
      _showMsg('اكتب نص الرسالة الجماعية أولاً.');
      return;
    }
    await _configService.sendAnnouncement(
      title: _annTitleCtrl.text.trim(),
      body: body,
      enabled: _annEnabled,
    );
    _showMsg('تم تحديث الرسالة الجماعية للزبائن.');
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: DefaultTabController(
        length: 4,
        child: Scaffold(
          appBar: AppBar(
            title: const Text('لوحة إدارة MON TEXTILES'),
            bottom: const TabBar(
              isScrollable: true,
              tabs: [
                Tab(text: 'الطلبات'),
                Tab(text: 'العملات'),
                Tab(text: 'الأقمشة'),
                Tab(text: 'الرسائل والتحكم'),
              ],
            ),
          ),
          body: TabBarView(
            children: [
              _buildOrdersTab(),
              _buildCurrenciesTab(),
              _buildFabricsTab(),
              _buildControlTab(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOrdersTab() {
    return StreamBuilder<List<TextileOrder>>(
      stream: _orderService.watchOrders(),
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        final orders = snap.data ?? [];
        if (orders.isEmpty) {
          return const Center(child: Text('لا توجد طلبات حالياً.'));
        }
        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: orders.length,
          itemBuilder: (context, i) {
            final o = orders[i];
            final isDone = o.status == 'done';
            return Card(
              child: ListTile(
                title: Text('${o.customerName} — ${o.customerPhone}'),
                subtitle: Text(
                  'الأصناف: ${o.items.length} | الحالة: ${isDone ? 'مكتمل' : 'جديد'}',
                ),
                trailing: IconButton(
                  icon: Icon(
                    isDone ? Icons.check_circle : Icons.radio_button_unchecked,
                    color: isDone ? Colors.green : Colors.orange,
                  ),
                  onPressed: () => _orderService.updateOrderStatus(
                    o.id ?? '',
                    isDone ? 'new' : 'done',
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildCurrenciesTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        TextField(
          controller: _currCodeCtrl,
          decoration: const InputDecoration(
            labelText: 'رمز العملة (مثال: EUR أو TRY)',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _currNameCtrl,
          decoration: const InputDecoration(
            labelText: 'اسم العملة (مثال: يورو / ليرة تركية)',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _currSymbolCtrl,
                decoration: const InputDecoration(
                  labelText: 'الرمز (€ / ₺)',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: _currRateCtrl,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: const InputDecoration(
                  labelText: 'معامل التحويل',
                  border: OutlineInputBorder(),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ElevatedButton.icon(
          onPressed: _saveCurrency,
          icon: const Icon(Icons.add),
          label: const Text('إضافة / تحديث عملة'),
        ),
        const Divider(height: 24),
        StreamBuilder<List<CurrencyConfig>>(
          stream: _configService.watchCurrencies(),
          builder: (context, snap) {
            final list = snap.data ?? [];
            if (list.isEmpty) {
              return const Text('لم تُضف عملات بعد في قاعدة البيانات.');
            }
            return Column(
              children: list
                  .map(
                    (c) => Card(
                      child: ListTile(
                        title: Text('${c.name} (${c.code})'),
                        subtitle: Text('الرمز: ${c.symbol} | المعامل: ${c.rateToBase}'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Switch(
                              value: c.active,
                              onChanged: (v) => _configService.upsertCurrency(
                                CurrencyConfig(
                                  code: c.code,
                                  name: c.name,
                                  symbol: c.symbol,
                                  rateToBase: c.rateToBase,
                                  active: v,
                                ),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _configService.deleteCurrency(c.code),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            );
          },
        ),
      ],
    );
  }

  Widget _buildFabricsTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        TextField(
          controller: _fabricNameCtrl,
          decoration: const InputDecoration(
            labelText: 'اسم نوع القماش الجديد',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: _fabricPriceCtrl,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(
            labelText: 'سعر المتر (اختياري)',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 10),
        ElevatedButton.icon(
          onPressed: _saveFabric,
          icon: const Icon(Icons.add),
          label: const Text('إضافة نوع قماش'),
        ),
        const Divider(height: 24),
        StreamBuilder<List<FabricConfig>>(
          stream: _configService.watchFabrics(),
          builder: (context, snap) {
            final list = snap.data ?? [];
            if (list.isEmpty) {
              return const Text('لم تُضف أقمشة مخصصة بعد.');
            }
            return Column(
              children: list
                  .map(
                    (f) => Card(
                      child: ListTile(
                        title: Text(f.name),
                        subtitle: Text('سعر المتر: ${f.pricePerMeter}'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Switch(
                              value: f.active,
                              onChanged: (v) => _configService.addOrUpdateFabric(
                                FabricConfig(
                                  id: f.id,
                                  name: f.name,
                                  pricePerMeter: f.pricePerMeter,
                                  active: v,
                                ),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => _configService.deleteFabric(f.id),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                  .toList(),
            );
          },
        ),
      ],
    );
  }

  Widget _buildControlTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        StreamBuilder<bool>(
          stream: _configService.watchOrdersEnabled(),
          builder: (context, snap) {
            final enabled = snap.data ?? true;
            return Card(
              child: SwitchListTile(
                title: const Text('استقبال طلبات الزبائن'),
                subtitle: Text(enabled ? 'مفتوح حالياً' : 'مغلق حالياً'),
                value: enabled,
                onChanged: (v) => _configService.setOrdersEnabled(v),
              ),
            );
          },
        ),
        const SizedBox(height: 14),
        StreamBuilder<AnnouncementConfig>(
          stream: _configService.watchAnnouncement(),
          builder: (context, snap) {
            if (!_annLoaded && snap.data != null) {
              _annTitleCtrl.text = snap.data!.title;
              _annBodyCtrl.text = snap.data!.body;
              _annEnabled = snap.data!.enabled;
              _annLoaded = true;
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'رسالة جماعية لجميع مستخدمي البرنامج',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _annTitleCtrl,
                  decoration: const InputDecoration(
                    labelText: 'عنوان الرسالة',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _annBodyCtrl,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'نص الرسالة الموجهة للزبائن',
                    border: OutlineInputBorder(),
                  ),
                ),
                SwitchListTile(
                  title: const Text('إظهار الرسالة للزبائن الآن'),
                  value: _annEnabled,
                  onChanged: (v) => setState(() => _annEnabled = v),
                ),
                ElevatedButton.icon(
                  onPressed: _sendAnnouncement,
                  icon: const Icon(Icons.send),
                  label: const Text('إرسال / تحديث الرسالة'),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}
