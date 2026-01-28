import 'package:flutter/material.dart';

class NoticeBanner extends StatelessWidget {
  const NoticeBanner({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 13, 2, 13),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        gradient: LinearGradient(
            colors: [Color(0xFF5181FD), Color(0xFF44C7FF)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 11,
              vertical: 20,
            ),
            decoration: BoxDecoration(
              // color: Colors.white.withOpacity(0.24),
              gradient: RadialGradient(
                  colors: [Color(0xFFFFC700), Colors.white.withOpacity(0.1)],
                  radius: 0.75),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Text(
              'Best\nNotice',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: const Color(0xFFFDFDFD),
                    fontWeight: FontWeight.w600,
                    fontFamily: 'Mukta',
                  ),
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Buy with Apple Card Monthly Installments.',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFFFDFDFD),
                        fontWeight: FontWeight.w600,
                        fontFamily: 'Mukta',
                      ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Pay \$22.04/mon. at 0% APR for eligible items in your ofer Apple Card.',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: const Color(0xFFDCE8FC),
                        fontFamily: 'Mukta',
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
