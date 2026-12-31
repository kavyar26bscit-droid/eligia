import 'package:flutter/material.dart';

import '../models/opportunity.dart';
import '../services/scholarship_assistant_service.dart';
import '../state/eligia_state.dart';
import 'opportunity_detail_sheet.dart';

class _ChatMessage {
  const _ChatMessage({
    required this.isUser,
    required this.text,
    this.opportunities = const [],
  });

  final bool isUser;
  final String text;
  final List<Opportunity> opportunities;
}

class AssistantScreen extends StatefulWidget {
  const AssistantScreen({
    super.key,
    required this.state,
  });

  final EligiaState state;

  @override
  State<AssistantScreen> createState() => _AssistantScreenState();
}

class _AssistantScreenState extends State<AssistantScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<_ChatMessage> _messages = [];

  @override
  void initState() {
    super.initState();
    _messages.add(
      _ChatMessage(
        isUser: false,
        text:
            'Hi ${widget.state.profile.firstName}! I\'m Eligia AI, your scholarship assistant. '
            'Ask me about eligibility, deadlines, documents, or recommendations.',
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _send(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;
    _controller.clear();

    final reply = ScholarshipAssistantService.respond(
      question: trimmed,
      profile: widget.state.profile,
      opportunities: widget.state.opportunities,
    );

    setState(() {
      _messages.add(_ChatMessage(isUser: true, text: trimmed));
      _messages.add(
        _ChatMessage(
          isUser: false,
          text: reply.text,
          opportunities: reply.suggestedOpportunities,
        ),
      );
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Eligia AI Assistant'),
      ),
      body: Column(
        children: [
          // Quick starter prompts
          SizedBox(
            height: 46,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              itemCount: ScholarshipAssistantService.starterPrompts.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final prompt = ScholarshipAssistantService.starterPrompts[index];
                return ActionChip(
                  label: Text(prompt),
                  onPressed: () => _send(prompt),
                );
              },
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                return Align(
                  alignment:
                      msg.isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.84,
                    ),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: msg.isUser
                          ? scheme.primary
                          : scheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          msg.text,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: msg.isUser
                                ? scheme.onPrimary
                                : scheme.onSurface,
                          ),
                        ),
                        if (msg.opportunities.isNotEmpty) ...[
                          const SizedBox(height: 10),
                          ...msg.opportunities.map(
                            (opp) => Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: Material(
                                color: scheme.surface,
                                borderRadius: BorderRadius.circular(12),
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(12),
                                  onTap: () => showOpportunityDetailSheet(
                                    context,
                                    opportunity: opp,
                                    state: widget.state,
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 10,
                                    ),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                opp.title,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: theme.textTheme.labelLarge,
                                              ),
                                              Text(
                                                '${opp.benefitHighlight} · ${widget.state.evaluate(opp).score}% match',
                                                style: theme.textTheme.labelSmall
                                                    ?.copyWith(
                                                  color: scheme.onSurfaceVariant,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Icon(
                                          Icons.chevron_right_rounded,
                                          size: 18,
                                          color: scheme.primary,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      textInputAction: TextInputAction.send,
                      onSubmitted: _send,
                      decoration: const InputDecoration(
                        hintText: 'Ask about scholarships, deadlines, docs...',
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton.filled(
                    tooltip: 'Send',
                    onPressed: () => _send(_controller.text),
                    icon: const Icon(Icons.send_rounded),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
