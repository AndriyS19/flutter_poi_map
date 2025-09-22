import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maplibre_gl/maplibre_gl.dart';
import 'package:test_maps/presentation/bloc/map_bloc.dart';
import 'package:test_maps/presentation/bloc/map_event.dart';
import 'package:test_maps/presentation/bloc/map_state.dart';
import 'package:test_maps/presentation/widgets/info_widget.dart';
import '../../core/constants/app_constants.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  MapLibreMapController? _controller;
  final Map<String, Symbol> _symbols = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('POI Map'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              context.read<MapBloc>().add(LoadPoisEvent());
            },
          ),
          IconButton(
            icon: const Icon(Icons.delete_forever),
            tooltip: 'Clear POI',
            onPressed: () async {
              final confirmed = await showDialog<bool>(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Clear data?'),
                  actions: [
                    TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('Cancel')),
                    ElevatedButton(onPressed: () => Navigator.of(context).pop(true), child: const Text('Clear')),
                  ],
                ),
              );

              if (confirmed ?? false) {
                context.read<MapBloc>().add(ClearAllPoisEvent());
              }
            },
          ),
        ],
      ),

      body: Stack(
        children: [
          BlocConsumer<MapBloc, MapState>(
            listener: (context, state) {
              if (state is MapLoaded) {
                _updateMapSymbols(state.pois.cast());
              }
            },
            builder: (context, state) {
              if (state is MapLoading) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is MapError) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.error_outline, size: 64, color: Theme.of(context).colorScheme.error),
                      const SizedBox(height: 16),
                      Text('Loading error', style: Theme.of(context).textTheme.headlineSmall),
                      const SizedBox(height: 8),
                      Text(state.message, style: Theme.of(context).textTheme.bodyMedium, textAlign: TextAlign.center),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          context.read<MapBloc>().add(LoadPoisEvent());
                        },
                        child: const Text('Try again'),
                      ),
                    ],
                  ),
                );
              }

              return MapLibreMap(
                onMapCreated: _onMapCreated,
                initialCameraPosition: const CameraPosition(
                  target: LatLng(AppConstants.lat, AppConstants.lng),
                  zoom: AppConstants.defaultZoom,
                ),
                onStyleLoadedCallback: _onStyleLoaded,
                myLocationEnabled: false,
                compassEnabled: true,
                logoViewMargins: const Point(-100, -100),
                styleString: "${AppConstants.styleUrl}?api_key=${AppConstants.apiKey}",
              );
            },
          ),

          // POI Info Widget
          BlocBuilder<MapBloc, MapState>(
            builder: (context, state) {
              if (state is MapLoaded && state.selectedPoi != null) {
                return Positioned(
                  bottom: 20,
                  left: 20,
                  right: 20,
                  child: PoiInfoWidget(
                    poi: state.selectedPoi!,
                    onClose: () {
                      context.read<MapBloc>().add(ClearSelectedPoiEvent());
                    },
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
    );
  }

  void _onMapCreated(MapLibreMapController controller) {
    _controller = controller;

    // Add symbol click listener
    controller.onSymbolTapped.add((symbol) {
      final poi = _getPoiBySymbol(symbol);
      if (poi != null) {
        context.read<MapBloc>().add(PoiSelectedEvent(poi));
      }
    });
  }

  void _onStyleLoaded() {
    // Style is loaded, ready to add symbols
    final currentState = context.read<MapBloc>().state;
    if (currentState is MapLoaded) {
      _updateMapSymbols(currentState.pois.cast());
    }
  }

  Future<void> _updateMapSymbols(List<dynamic> pois) async {
    if (_controller == null) return;

    // Clear existing symbols
    for (final symbol in _symbols.values) {
      await _controller!.removeSymbol(symbol);
    }
    _symbols.clear();

    for (final poi in pois) {
      final symbol = await _controller!.addSymbol(
        SymbolOptions(
          geometry: LatLng(poi.latitude, poi.longitude),
          iconImage: 'custom-marker',
          iconSize: 1.2,
          textField: poi.name,
          textOffset: const Offset(0, 2.5),
          textSize: 16,
          textColor: '#1E1E1E',
          textHaloColor: '#FFFFFF',
          textHaloWidth: 1.35,
          textAnchor: 'top',
          textJustify: 'center',
        ),
      );
      _symbols[poi.id?.toString() ?? poi.name] = symbol;
    }
  }

  dynamic _getPoiBySymbol(Symbol symbol) {
    final currentState = context.read<MapBloc>().state;
    if (currentState is MapLoaded) {
      final symbolEntry = _symbols.entries.cast<MapEntry<String, Symbol>>().firstWhere(
        (entry) => entry.value == symbol,
        orElse: () => MapEntry<String, Symbol>('', Symbol('', SymbolOptions(geometry: LatLng(0, 0)))),
      );

      if (symbolEntry.key.isEmpty) return null;

      try {
        return currentState.pois.firstWhere((poi) => (poi.id?.toString() ?? poi.name) == symbolEntry.key);
      } catch (e) {
        return null;
      }
    }
    return null;
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }
}
