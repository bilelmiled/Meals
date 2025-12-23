import 'package:flutter/material.dart';
import 'package:meals/providers/filters_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
//import 'package:meals/screens/tabs.dart';
//import 'package:meals/widgets/main_drawer.dart';

class FiltersScreen extends ConsumerWidget {
  const FiltersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeFilters = ref.watch(filtersProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('your filters'),
      ),
      body: Column(
        children: [
          SwitchListTile(
            value: activeFilters[Filter.glutenFree]!,
            onChanged: (isCheck) {
              ref
                  .read(filtersProvider.notifier)
                  .setFilter(Filter.glutenFree, isCheck);
            },
            title: const Text('Gluten Free'),
            subtitle: const Text('Only glten free meals'),
            activeColor: Colors.orange,
            contentPadding: const EdgeInsets.only(left: 34, right: 22),
          ),
          SwitchListTile(
            value: activeFilters[Filter.lactoseFree]!,
            onChanged: (isCheck) {
              ref
                  .read(filtersProvider.notifier)
                  .setFilter(Filter.lactoseFree, isCheck);
            },
            title: const Text('Lactose Free'),
            subtitle: const Text('Only Lactose free meals'),
            activeColor: Colors.orange,
            contentPadding: const EdgeInsets.only(left: 34, right: 22),
          ),
          SwitchListTile(
            value: activeFilters[Filter.vegetarian]!,
            onChanged: (isCheck) {
              ref
                  .read(filtersProvider.notifier)
                  .setFilter(Filter.vegetarian, isCheck);
            },
            title: const Text('vegetarian'),
            subtitle: const Text('Only vegetarian meals'),
            activeColor: Colors.orange,
            contentPadding: const EdgeInsets.only(left: 34, right: 22),
          ),
          SwitchListTile(
            value: activeFilters[Filter.vegan]!,
            onChanged: (isCheck) {
              ref
                  .read(filtersProvider.notifier)
                  .setFilter(Filter.vegan, isCheck);
            },
            title: const Text('vegan'),
            subtitle: const Text('Only vegan meals'),
            activeColor: Colors.orange,
            contentPadding: const EdgeInsets.only(left: 34, right: 22),
          )
        ],
      ),
    );
  }
}



/*class FiltersScreen extends StatefulWidget {
  const FiltersScreen({super.key,required this.currentFilters});

  final Map<Filter,bool> currentFilters;

  @override
  State<FiltersScreen> createState() {
    return _filtersScreenState();
  }
}

class _filtersScreenState extends State<FiltersScreen> {
  var _glutenFreeFilterSet = false;
  var _lactoseFreeFilterSet = false;
  var _vegeFreeFilterSet = false;
  var _veganFreeFilterSet = false;

  @override
  void initState() {
    super.initState();
    _glutenFreeFilterSet = widget.currentFilters[Filter.glutenFree]!;
  _lactoseFreeFilterSet = widget.currentFilters[Filter.lactoseFree]!;
  _vegeFreeFilterSet = widget.currentFilters[Filter.vegetarian]!;
  _veganFreeFilterSet = widget.currentFilters[Filter.vegan]!;


  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('your filters'),
      ),
      /*drawer: MainDrawer(onSelectScreen: (id) { 
        Navigator.of(context).pop();
        if(id == 'meals')
        {
          Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (ctx) => const TabsScreen()));
        }
      }),*/
      body: PopScope(
        canPop: false,
  onPopInvokedWithResult: (bool didPop, dynamic result) {
    if(didPop) return;
      Navigator.of(context).pop({
        Filter.glutenFree: _glutenFreeFilterSet,
        Filter.lactoseFree: _lactoseFreeFilterSet,
        Filter.vegetarian: _vegeFreeFilterSet,
        Filter.vegan: _veganFreeFilterSet,
      });
    },
        child: Column(
          children: [
            SwitchListTile(
              value: _glutenFreeFilterSet,
              onChanged: (isCheck) {
                setState(() {
                  _glutenFreeFilterSet = isCheck;
                });
              },
              title: const Text('Gluten Free'),
              subtitle: const Text('Only glten free meals'),
              activeColor: Colors.orange,
              contentPadding: const EdgeInsets.only(left: 34, right: 22),
            ),
            SwitchListTile(
              value: _lactoseFreeFilterSet,
              onChanged: (isCheck) {
                setState(() {
                  _lactoseFreeFilterSet = isCheck;
                });
              },
              title: const Text('Lactose Free'),
              subtitle: const Text('Only Lactose free meals'),
              activeColor: Colors.orange,
              contentPadding: const EdgeInsets.only(left: 34, right: 22),
            ),
            SwitchListTile(
              value: _vegeFreeFilterSet,
              onChanged: (isCheck) {
                setState(() {
                  _vegeFreeFilterSet = isCheck;
                });
              },
              title: const Text('vegetarian'),
              subtitle: const Text('Only vegetarian meals'),
              activeColor: Colors.orange,
              contentPadding: const EdgeInsets.only(left: 34, right: 22),
            ),
            SwitchListTile(
              value: _veganFreeFilterSet,
              onChanged: (isCheck) {
                setState(() {
                  _veganFreeFilterSet = isCheck;
                });
              },
              title: const Text('vegan'),
              subtitle: const Text('Only vegan meals'),
              activeColor: Colors.orange,
              contentPadding: const EdgeInsets.only(left: 34, right: 22),
            )
          ],
        ),
      ),
    );
  }
}
*/
