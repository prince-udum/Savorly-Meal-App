import 'package:flutter/material.dart';
import 'package:savorly/widgets/main_drawer.dart';

class FiltersScreen extends StatefulWidget {
  const FiltersScreen({
    super.key,
    required this.saveFilters,
    required this.currentFilters,
  });

  final Function saveFilters;
  final Map<String, bool> currentFilters;

  static const routeName = '/filters';

  @override
  State<FiltersScreen> createState() => _FiltersScreenState();
}

class _FiltersScreenState extends State<FiltersScreen> {
  var _glutenFree = false;
  var _vegetarianFree = false;
  var _veganFree = false;
  var _lactoseFree = false;

  @override
  initState() {
    _glutenFree = widget.currentFilters['gluten'] == true;
    _lactoseFree = widget.currentFilters['lactose'] == true;
    _veganFree = widget.currentFilters['vegan'] == true;
    _vegetarianFree = widget.currentFilters['vegetarian'] == true;
    super.initState();
  }

  Widget _buildSwitchListTile(
    String title,
    String subTitle,
    bool currentValue,
    ValueChanged<bool> updateValue,
  ) {
    return SwitchListTile(
      value: currentValue,
      onChanged: updateValue,
      title: Text(
        title,
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
      ),
      subtitle: Text(
        subTitle,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Your Filters'),
        actions: [
          IconButton(
            onPressed: () {
              final selectedFilters = {
                'glutten': _glutenFree,
                'lactose': _lactoseFree,
                'vegetarian': _vegetarianFree,
                'vegan': _veganFree,
              };

              widget.saveFilters(selectedFilters);
            },
            icon: Icon(Icons.save),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            child: Text(
              'Adjust your meal selection',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                _buildSwitchListTile(
                  'Gluten-free',
                  'Only include gluten-free meals',
                  _glutenFree,
                  (newValue) {
                    setState(() {
                      _glutenFree = newValue;
                    });
                  },
                ),
                _buildSwitchListTile(
                  'Lactose-free',
                  'Only include lactose-free meals',
                  _lactoseFree,
                  (newValue) {
                    setState(() {
                      _lactoseFree = newValue;
                    });
                  },
                ),
                _buildSwitchListTile(
                  'Vegetarian-free',
                  'Only include vegetarian-free meals',
                  _vegetarianFree,
                  (newValue) {
                    setState(() {
                      _vegetarianFree = newValue;
                    });
                  },
                ),
                _buildSwitchListTile(
                  'Vegan-free',
                  'Only include vegan-free meals',
                  _veganFree,
                  (newValue) {
                    setState(() {
                      _veganFree = newValue;
                    });
                  },
                ),
              ],
            ),
          ),
        ],
      ),
      drawer: MainDrawer(),
    );
  }
}
