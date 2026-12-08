import 'package:flutter/material.dart';
import 'dart:io';


class TestScreen extends StatefulWidget {
  const TestScreen({super.key});

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  String status = "Ready";

  // ❌ SYNCHRONOUS BLOCKING: UI Freeze 
  void runSyncTask() {
    debugPrint('Sync Task Started...');
    // setState(() => status = "Sync Task Started...");≥÷≤
    // Block UI Thread 
    sleep(Duration(seconds: 3)); 
     debugPrint('Sync Task End...');
    setState(() => status = "Sync Task Finished!");
  }

  // ✅ ASYNCHRONOUS NON-BLOCKING
  Future<void> runAsyncTask() async {
    setState(() => status = "Async Task Started...");
     debugPrint('print 1');
    // Transger Control to Event Loop 
    await Future.delayed(Duration(seconds: 3)); 
     debugPrint('print 2 ...');
    setState(() => status = "Async Task Finished!");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Sync vs Async Visual Demo")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //  Spinner to check UI Thread Block 
            CircularProgressIndicator(), 
            SizedBox(height: 20),
            Text(status, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 30),
            
            ElevatedButton(
              onPressed: runSyncTask,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: Text("Run Sync (UI Freeze)"),
            ),
            SizedBox(height: 10),
            
            ElevatedButton(
              onPressed: runAsyncTask,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
              child: Text("Run Async (Render UI)"),
            ),
          ],
        ),
      ),
    );
  }
}