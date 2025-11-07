import 'package:dokanapp/Models/PrivacyPolicyListingModel.dart';
import 'package:flutter/material.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'package:provider/provider.dart';
import '../Provider/token.dart';
import '../Services/privacypolicy.dart';

class PrivacyPolicyView extends StatefulWidget {
  const PrivacyPolicyView({super.key});

  @override
  State<PrivacyPolicyView> createState() => _PrivacyPolicyViewState();
}

class _PrivacyPolicyViewState extends State<PrivacyPolicyView> {
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    var tokenProvider = Provider.of<TokenProvider>(context);
    return Scaffold(
      body: LoadingOverlay(
        isLoading: isLoading,
        child: FutureProvider.value(
          value: PrivacypolicyServices()
              .getAllPrivacyPolicies(tokenProvider.getToken()),
          initialData: PrivacyPolicyListingModel(),
          builder: (context, child) {
            PrivacyPolicyListingModel privacyPolicyListingModel =
                context.watch<PrivacyPolicyListingModel>();
            return privacyPolicyListingModel.policies == null
                ? Center(
                    child: CircularProgressIndicator(),
                  )
                : SizedBox(
                    height: MediaQuery.of(context).size.height,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount:
                          privacyPolicyListingModel.policies?.length ?? 0,
                      itemBuilder: (context, index) {
                        final item = privacyPolicyListingModel.policies![index];
                        return Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 24, right: 30, top: 50),
                              child: Text(
                                item.title ?? '',
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 24, right: 30, top: 30),
                              child: SizedBox(
                                width: MediaQuery.of(context).size.width * 0.9,
                                // give a fixed width for each item so text can wrap
                                child: Text(
                                  item.description ?? '',
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w400,
                                    letterSpacing: 1,
                                    height: 1.0, // nice paragraph spacing
                                  ),
                                  softWrap: true,
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  );
          },
        ),
      ),
    );
  }
}
