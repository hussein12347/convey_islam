import 'package:flutter/material.dart';

import '../../generated/l10n.dart';
import 'custom_button.dart';

class NoInternetWidget extends StatelessWidget {
  final VoidCallback? onRetry;
  const NoInternetWidget({
    super.key, this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      width:400,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(S.of(context).nointernetConnection, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),),
          const SizedBox(height: 16),
          CustomButton(
            onPressed: () {
              if (onRetry != null) {
                onRetry!();
              }
            },
            text: S.of(context).tryAgain,
          ),
        ],
      ),
    );
  }
}
