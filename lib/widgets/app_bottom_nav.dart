import 'package:material_ui/material_ui.dart';
import '../core/theme.dart';

enum TravellerTab {
  explore('Explore', Icons.home_outlined),
  search('Search', Icons.search),
  trips('Trips', Icons.calendar_today_outlined),
  saved('Saved', Icons.favorite_border),
  account('Account', Icons.person_outline);

  const TravellerTab(this.label, this.icon);
  final String label;
  final IconData icon;
}

class AppBottomNav extends StatelessWidget {
  const AppBottomNav({super.key, required this.selected, required this.onSelect});

  final TravellerTab selected;
  final ValueChanged<TravellerTab> onSelect;

  @override
  Widget build(BuildContext context) => Material(
    color: mist,
    elevation: 3,
    child: SafeArea(
      top: false,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final tab in TravellerTab.values)
            Expanded(
              child: Semantics(
                selected: tab == selected,
                button: true,
                label: tab.label,
                child: InkWell(
                  key: ValueKey('traveller-tab-${tab.name}'),
                  onTap: () => onSelect(tab),
                  child: ExcludeSemantics(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(minHeight: 64),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 2),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: tab == selected ? sage : Colors.transparent,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Icon(tab.icon, color: tab == selected ? forest : muted),
                            ),
                            const SizedBox(height: 4),
                            Text(tab.label, textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 11, fontWeight: tab == selected
                                  ? FontWeight.w700 : FontWeight.w500,
                                  color: tab == selected ? forest : ink)),
                            if (tab == selected) ...[
                              const SizedBox(height: 4),
                              const DecoratedBox(
                                decoration: BoxDecoration(color: gold, shape: BoxShape.circle),
                                child: SizedBox(width: 5, height: 5),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    ),
  );
}
