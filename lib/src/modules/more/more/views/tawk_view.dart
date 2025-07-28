import "package:flutter/material.dart";
import "package:flutter_tawkto/flutter_tawk.dart";
import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../../../reuseable/components/app_bar_text.dart";
import "../../../../reuseable/components/buttons/app_bar_back_button.dart";
import "../../../home/home/providers/home_provider.dart";

class TawkChatScreen extends ConsumerStatefulWidget {
  static const routeName = "/tawk_chat";
  const TawkChatScreen({super.key});

  @override
  ConsumerState<TawkChatScreen> createState() => _TawkChatScreenState();
}

class _TawkChatScreenState extends ConsumerState<TawkChatScreen> {
  bool _isLoading = true;
  bool _hasError = false;

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(homeProvider).userProfile;

    return Scaffold(
      appBar: AppBar(
        leading: const AppBarBackButton(),
        title: const AppBarText("Live Chat"),
        // backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        actions: [
          if (_hasError)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: IconButton(
                icon: const Icon(Icons.refresh),
                onPressed: () {
                  setState(() {
                    _isLoading = true;
                    _hasError = false;
                  });
                },
                tooltip: "Reload Chat",
              ),
            ),
        ],
      ),
      body: SafeArea(
        child: Stack(
          children: [
            // Main Tawk widget
            Tawk(
              directChatLink:
                  "https://tawk.to/chat/62308fc6a34c2456412b29b5/1fu6r38rm", // Replace with your actual link
              visitor: TawkVisitor(
                name: (user?.firstName != null && user?.lastName != null)
                    ? "${user?.firstName} ${user?.lastName}"
                    : "Guest User",
                email: user?.email ?? "",
              ),
              onLoad: () {
                if (mounted) {
                  setState(() {
                    _isLoading = false;
                    _hasError = false;
                  });
                }
              },
              onLinkTap: (String url) {
                debugPrint("Tawk link tapped: $url");
                // Handle external links if needed
              },
              placeholder: Container(
                width: double.infinity,
                height: double.infinity,
                color: Theme.of(context).scaffoldBackgroundColor,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 40,
                      height: 40,
                      child: CircularProgressIndicator(
                        strokeWidth: 3,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Theme.of(context).primaryColor,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      "Connecting to support...",
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Colors.grey[600],
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      user?.firstName != null
                          ? "Hello ${user?.firstName} ${user?.lastName}!"
                          : "Please wait while we connect you",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.grey[500],
                          ),
                    ),
                  ],
                ),
              ),
            ),

            // Error overlay
            if (_hasError)
              Container(
                width: double.infinity,
                height: double.infinity,
                color: Theme.of(context).scaffoldBackgroundColor,
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.chat_bubble_outline,
                          size: 64,
                          color: Colors.grey[400],
                        ),
                        const SizedBox(height: 24),
                        Text(
                          "Unable to load chat",
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          "Please check your internet connection and try again.",
                          textAlign: TextAlign.center,
                          style:
                              Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    color: Colors.grey[600],
                                  ),
                        ),
                        const SizedBox(height: 32),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: () {
                              setState(() {
                                _isLoading = true;
                                _hasError = false;
                              });
                            },
                            icon: const Icon(Icons.refresh),
                            label: const Text("Try Again"),
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextButton(
                          onPressed: () => Navigator.of(context).pop(),
                          child: const Text("Go Back"),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

// Optional: Helper class for easy navigation
class TawkChatHelper {
  static void openChat(BuildContext context) {
    Navigator.of(context).pushNamed(TawkChatScreen.routeName);
  }

  static void openChatWithMaterialRoute(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => const TawkChatScreen(),
      ),
    );
  }
}
