import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:table_calendar/table_calendar.dart';

class JournalEntryPage extends StatefulWidget {
  final DateTime date;

  const JournalEntryPage({super.key, required this.date});

  @override
  State<JournalEntryPage> createState() => _JournalEntryPageState();
}

class _JournalEntryPageState extends State<JournalEntryPage> {
  final TextEditingController _controller = TextEditingController();
  Timer? _debounce;
  late final String _storageKey;

  @override
  void initState() {
    super.initState();
    // Use a consistent date format for the storage key
    _storageKey = DateFormat('yyyy-MM-dd').format(widget.date);
    _loadEntry();
    _controller.addListener(_onTextChanged);
  }

  Future<void> _loadEntry() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _controller.text = prefs.getString(_storageKey) ?? '';
    });
  }

  void _onTextChanged() {
    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () async {
      final prefs = await SharedPreferences.getInstance();
      prefs.setString(_storageKey, _controller.text);
    });
  }

  @override
  void dispose() {
    _controller.removeListener(_onTextChanged);
    _controller.dispose();
    _debounce?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Column(
        children: [
          // Date display at the top right
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              DateFormat('MMMM d, yyyy').format(widget.date),
              style: theme.textTheme.bodyMedium?.copyWith(
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
          const SizedBox(
            height: 16,
          ),
          // Expanded text field that fills the remaining space
          Expanded(
            child: TextField(
              controller: _controller,
              keyboardType: TextInputType.multiline,
              maxLines: null,
              expands: true,
              autofocus: isSameDay(widget.date, DateTime.now()),
              style: theme.textTheme.bodyLarge,
              decoration: InputDecoration(
                hintText: 'What are you grateful for today?',
                border: InputBorder.none,
                hintStyle: theme.textTheme.bodyLarge!.copyWith(
                  color: theme.textTheme.bodyLarge!.color!.withAlpha(
                    (0.5 * 255).round(),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
